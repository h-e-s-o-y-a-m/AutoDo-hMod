.class public final Lio/netty/handler/codec/mqtt/MqttEncoder;
.super Lio/netty/handler/codec/MessageToMessageEncoder;
.source "MqttEncoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToMessageEncoder<",
        "Lio/netty/handler/codec/mqtt/MqttMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/netty/channel/ChannelHandler$Sharable;
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final INSTANCE:Lio/netty/handler/codec/mqtt/MqttEncoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttEncoder;

    invoke-direct {v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;-><init>()V

    sput-object v0, Lio/netty/handler/codec/mqtt/MqttEncoder;->INSTANCE:Lio/netty/handler/codec/mqtt/MqttEncoder;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToMessageEncoder;-><init>()V

    return-void
.end method

.method static doEncode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;
    .locals 2

    .line 64
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttEncoder$1;->$SwitchMap$io$netty$handler$codec$mqtt$MqttMessageType:[I

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->messageType()Lio/netty/handler/codec/mqtt/MqttMessageType;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttMessageType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 104
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown message type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->messageType()Lio/netty/handler/codec/mqtt/MqttMessageType;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessageType;->value()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 101
    :pswitch_0
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeMessageWithOnlySingleByteFixedHeader(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 97
    :pswitch_1
    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeReasonCodePlusPropertiesMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 93
    :pswitch_2
    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePubReplyMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_3
    instance-of v0, p1, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;

    if-eqz v0, :cond_0

    .line 85
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeUnsubAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 87
    :cond_0
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeMessageWithOnlySingleByteFixedHeaderAndMessageId(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 81
    :pswitch_4
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeSubAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttSubAckMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 78
    :pswitch_5
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeUnsubscribeMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 75
    :pswitch_6
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeSubscribeMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_7
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttPublishMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePublishMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttPublishMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 69
    :pswitch_8
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeConnAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttConnAckMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_9
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttConnectMessage;

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeConnectMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttConnectMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static encodeConnAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttConnAckMessage;)Lio/netty/buffer/ByteBuf;
    .locals 3

    .line 235
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 237
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v1

    .line 238
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    .line 236
    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 241
    :try_start_0
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-interface {p0, v1}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 242
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v1

    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v1

    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 243
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 244
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;->isSessionPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 245
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;->connectReturnCode()Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 246
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 250
    throw p0
.end method

.method private static encodeConnectMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttConnectMessage;)Lio/netty/buffer/ByteBuf;
    .locals 17

    .line 114
    invoke-virtual/range {p1 .. p1}, Lio/netty/handler/codec/mqtt/MqttConnectMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v0

    .line 115
    invoke-virtual/range {p1 .. p1}, Lio/netty/handler/codec/mqtt/MqttConnectMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;

    move-result-object v1

    .line 116
    invoke-virtual/range {p1 .. p1}, Lio/netty/handler/codec/mqtt/MqttConnectMessage;->payload()Lio/netty/handler/codec/mqtt/MqttConnectPayload;

    move-result-object v2

    .line 117
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->name()Ljava/lang/String;

    move-result-object v3

    .line 118
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->version()I

    move-result v4

    int-to-byte v4, v4

    .line 117
    invoke-static {v3, v4}, Lio/netty/handler/codec/mqtt/MqttVersion;->fromProtocolNameAndLevel(Ljava/lang/String;B)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v3

    move-object/from16 v4, p0

    .line 119
    invoke-static {v4, v3}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->setMqttVersion(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttVersion;)V

    .line 122
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasUserName()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasPassword()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    new-instance v0, Lio/netty/handler/codec/EncoderException;

    const-string v1, "Without a username, the password MUST be not set"

    invoke-direct {v0, v1}, Lio/netty/handler/codec/EncoderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_1
    :goto_0
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->clientIdentifier()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x17

    .line 128
    invoke-static {v3, v6, v5}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->isValidClientId(Lio/netty/handler/codec/mqtt/MqttVersion;ILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 131
    invoke-static {v5}, Lio/netty/buffer/ByteBufUtil;->utf8Bytes(Ljava/lang/CharSequence;)I

    move-result v6

    add-int/lit8 v7, v6, 0x2

    const/4 v8, 0x0

    add-int/2addr v7, v8

    .line 135
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->willTopic()Ljava/lang/String;

    move-result-object v9

    .line 136
    invoke-static {v9}, Lio/netty/handler/codec/mqtt/MqttEncoder;->nullableUtf8Bytes(Ljava/lang/String;)I

    move-result v10

    .line 137
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->willMessageInBytes()[B

    move-result-object v11

    if-eqz v11, :cond_2

    goto :goto_1

    .line 138
    :cond_2
    sget-object v11, Lio/netty/util/internal/EmptyArrays;->EMPTY_BYTES:[B

    .line 139
    :goto_1
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isWillFlag()Z

    move-result v12

    if-eqz v12, :cond_3

    add-int/lit8 v12, v10, 0x2

    add-int/2addr v7, v12

    .line 141
    array-length v12, v11

    add-int/lit8 v12, v12, 0x2

    add-int/2addr v7, v12

    .line 144
    :cond_3
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->userName()Ljava/lang/String;

    move-result-object v12

    .line 145
    invoke-static {v12}, Lio/netty/handler/codec/mqtt/MqttEncoder;->nullableUtf8Bytes(Ljava/lang/String;)I

    move-result v13

    .line 146
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasUserName()Z

    move-result v14

    if-eqz v14, :cond_4

    add-int/lit8 v14, v13, 0x2

    add-int/2addr v7, v14

    .line 150
    :cond_4
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->passwordInBytes()[B

    move-result-object v14

    if-eqz v14, :cond_5

    goto :goto_2

    .line 151
    :cond_5
    sget-object v14, Lio/netty/util/internal/EmptyArrays;->EMPTY_BYTES:[B

    .line 152
    :goto_2
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasPassword()Z

    move-result v15

    if-eqz v15, :cond_6

    .line 153
    array-length v15, v14

    add-int/lit8 v15, v15, 0x2

    add-int/2addr v7, v15

    .line 157
    :cond_6
    invoke-virtual {v3}, Lio/netty/handler/codec/mqtt/MqttVersion;->protocolNameBytes()[B

    move-result-object v15

    .line 160
    invoke-interface/range {p0 .. p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v8

    .line 161
    invoke-virtual/range {p1 .. p1}, Lio/netty/handler/codec/mqtt/MqttConnectMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v4

    .line 158
    invoke-static {v3, v8, v4}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v4

    .line 164
    :try_start_0
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isWillFlag()Z

    move-result v8

    if-eqz v8, :cond_7

    .line 165
    invoke-interface/range {p0 .. p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v8

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttConnectPayload;->willProperties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    invoke-static {v3, v8, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v2

    .line 166
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v3

    add-int/2addr v7, v3

    goto :goto_3

    .line 168
    :cond_7
    sget-object v2, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 171
    :goto_3
    :try_start_1
    array-length v3, v15

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v8

    add-int/2addr v3, v8

    add-int/2addr v3, v7

    .line 174
    invoke-static {v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    .line 175
    invoke-interface/range {p0 .. p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v8

    add-int/2addr v7, v3

    invoke-interface {v8, v7}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v7

    .line 176
    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v0

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 177
    invoke-static {v7, v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 179
    array-length v0, v15

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 180
    invoke-virtual {v7, v15}, Lio/netty/buffer/ByteBuf;->writeBytes([B)Lio/netty/buffer/ByteBuf;

    .line 182
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->version()I

    move-result v0

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 183
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getConnVariableHeaderFlag(Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;)I

    move-result v0

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 184
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->keepAliveTimeSeconds()I

    move-result v0

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 185
    invoke-virtual {v7, v4}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 188
    invoke-static {v7, v5, v6}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeExactUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;I)V

    .line 189
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isWillFlag()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 190
    invoke-virtual {v7, v2}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 191
    invoke-static {v7, v9, v10}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeExactUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;I)V

    .line 192
    array-length v0, v11

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 193
    array-length v0, v11

    const/4 v3, 0x0

    invoke-virtual {v7, v11, v3, v0}, Lio/netty/buffer/ByteBuf;->writeBytes([BII)Lio/netty/buffer/ByteBuf;

    .line 195
    :cond_8
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasUserName()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 196
    invoke-static {v7, v12, v13}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeExactUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;I)V

    .line 198
    :cond_9
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasPassword()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 199
    array-length v0, v14

    invoke-virtual {v7, v0}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 200
    array-length v0, v14

    const/4 v1, 0x0

    invoke-virtual {v7, v14, v1, v0}, Lio/netty/buffer/ByteBuf;->writeBytes([BII)Lio/netty/buffer/ByteBuf;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    :cond_a
    :try_start_2
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 207
    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object v7

    :catchall_0
    move-exception v0

    .line 204
    :try_start_3
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 205
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    .line 207
    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 208
    throw v0

    .line 129
    :cond_b
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttIdentifierRejectedException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid clientIdentifier: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/netty/handler/codec/mqtt/MqttIdentifierRejectedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static encodeMessageWithOnlySingleByteFixedHeader(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;
    .locals 1

    .line 566
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object p1

    const/4 v0, 0x2

    .line 567
    invoke-interface {p0, v0}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 568
    invoke-static {p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    const/4 p1, 0x0

    .line 569
    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    return-object p0
.end method

.method private static encodeMessageWithOnlySingleByteFixedHeaderAndMessageId(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;
    .locals 3

    .line 506
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v0

    .line 507
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->variableHeader()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    .line 508
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;->messageId()I

    move-result p1

    const/4 v1, 0x2

    .line 511
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v1

    .line 512
    invoke-interface {p0, v2}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 513
    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v0

    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 514
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 515
    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    return-object p0
.end method

.method private static encodeProperties(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;
    .locals 5

    .line 585
    invoke-interface {p0}, Lio/netty/buffer/ByteBufAllocator;->buffer()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 588
    :try_start_0
    invoke-interface {p0}, Lio/netty/buffer/ByteBufAllocator;->buffer()Lio/netty/buffer/ByteBuf;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 590
    :try_start_1
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttProperties;->listAll()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;

    .line 591
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    .line 592
    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->valueOf(I)Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    move-result-object v2

    .line 593
    sget-object v3, Lio/netty/handler/codec/mqtt/MqttEncoder$1;->$SwitchMap$io$netty$handler$codec$mqtt$MqttProperties$MqttPropertyType:[I

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    .line 656
    new-instance p1, Lio/netty/handler/codec/EncoderException;

    goto/16 :goto_2

    .line 649
    :pswitch_0
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 650
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$BinaryProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$BinaryProperty;->value:Ljava/lang/Object;

    check-cast v1, [B

    .line 651
    array-length v2, v1

    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 652
    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Lio/netty/buffer/ByteBuf;->writeBytes([BII)Lio/netty/buffer/ByteBuf;

    goto :goto_0

    .line 639
    :pswitch_1
    move-object v2, v1

    check-cast v2, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    iget-object v2, v2, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    .line 641
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    .line 642
    iget v4, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v4}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 643
    iget-object v4, v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->key:Ljava/lang/String;

    invoke-static {p0, v4}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeEagerUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V

    .line 644
    iget-object v3, v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->value:Ljava/lang/String;

    invoke-static {p0, v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeEagerUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V

    goto :goto_1

    .line 635
    :pswitch_2
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 636
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeEagerUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V

    goto :goto_0

    .line 624
    :pswitch_3
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 625
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 626
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    goto :goto_0

    .line 619
    :pswitch_4
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 620
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 621
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeInt(I)Lio/netty/buffer/ByteBuf;

    goto/16 :goto_0

    .line 610
    :pswitch_5
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 611
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 612
    invoke-virtual {v1}, Ljava/lang/Integer;->shortValue()S

    move-result v1

    .line 613
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    goto/16 :goto_0

    .line 602
    :pswitch_6
    iget v2, v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 603
    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->byteValue()B

    move-result v1

    .line 604
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    goto/16 :goto_0

    .line 656
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown property type: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lio/netty/handler/codec/EncoderException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 659
    :cond_1
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p1

    invoke-static {v0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 660
    invoke-virtual {v0, p0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 664
    :try_start_2
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object v0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 665
    throw p1
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p0

    .line 667
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 668
    throw p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;
    .locals 1

    .line 577
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttVersion;->MQTT_5:Lio/netty/handler/codec/mqtt/MqttVersion;

    if-ne p0, v0, :cond_0

    .line 578
    invoke-static {p1, p2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeProperties(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0

    .line 580
    :cond_0
    sget-object p0, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    return-object p0
.end method

.method private static encodePubReplyMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;
    .locals 8

    .line 461
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->variableHeader()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;

    if-eqz v0, :cond_3

    .line 462
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v0

    .line 464
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->variableHeader()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;

    .line 465
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;->messageId()I

    move-result v1

    .line 470
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v2

    .line 471
    sget-object v3, Lio/netty/handler/codec/mqtt/MqttVersion;->MQTT_5:Lio/netty/handler/codec/mqtt/MqttVersion;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    .line 472
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;->reasonCode()B

    move-result v2

    if-nez v2, :cond_0

    .line 473
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 474
    :cond_0
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v2

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v3

    invoke-static {v2, v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeProperties(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v2

    .line 476
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v3

    add-int/lit8 v3, v3, 0x3

    move v5, v4

    goto :goto_0

    .line 478
    :cond_1
    sget-object v2, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    const/4 v3, 0x0

    const/4 v5, 0x2

    move v7, v5

    move v5, v3

    move v3, v7

    .line 484
    :goto_0
    :try_start_0
    invoke-static {v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v6

    add-int/2addr v6, v4

    .line 485
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v6, v3

    invoke-interface {p0, v6}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 486
    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v0

    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 487
    invoke-static {p0, v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 488
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    if-eqz v5, :cond_2

    .line 490
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPubReplyMessageVariableHeader;->reasonCode()B

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 492
    :cond_2
    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 497
    throw p0

    .line 499
    :cond_3
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeMessageWithOnlySingleByteFixedHeaderAndMessageId(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0
.end method

.method private static encodePublishMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttPublishMessage;)Lio/netty/buffer/ByteBuf;
    .locals 7

    .line 424
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 425
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPublishMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v1

    .line 426
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPublishMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttPublishVariableHeader;

    move-result-object v2

    .line 427
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPublishMessage;->payload()Lio/netty/buffer/ByteBuf;

    move-result-object v3

    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->duplicate()Lio/netty/buffer/ByteBuf;

    move-result-object v3

    .line 429
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttPublishVariableHeader;->topicName()Ljava/lang/String;

    move-result-object v4

    .line 430
    invoke-static {v4}, Lio/netty/buffer/ByteBufUtil;->utf8Bytes(Ljava/lang/CharSequence;)I

    move-result v5

    .line 433
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v6

    .line 434
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPublishMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttPublishVariableHeader;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttPublishVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object p1

    .line 432
    invoke-static {v0, v6, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    add-int/lit8 v0, v5, 0x2

    .line 438
    :try_start_0
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->qosLevel()Lio/netty/handler/codec/mqtt/MqttQoS;

    move-result-object v6

    invoke-virtual {v6}, Lio/netty/handler/codec/mqtt/MqttQoS;->value()I

    move-result v6

    if-lez v6, :cond_0

    const/4 v6, 0x2

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    add-int/2addr v0, v6

    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v6

    add-int/2addr v0, v6

    .line 439
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v6

    add-int/2addr v0, v6

    .line 441
    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    .line 443
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v6, v0

    invoke-interface {p0, v6}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 444
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v6

    invoke-virtual {p0, v6}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 445
    invoke-static {p0, v0}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 446
    invoke-static {p0, v4, v5}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeExactUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;I)V

    .line 447
    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->qosLevel()Lio/netty/handler/codec/mqtt/MqttQoS;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/handler/codec/mqtt/MqttQoS;->value()I

    move-result v0

    if-lez v0, :cond_1

    .line 448
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttPublishVariableHeader;->packetId()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 450
    :cond_1
    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 451
    invoke-virtual {p0, v3}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 456
    throw p0
.end method

.method private static encodeReasonCodePlusPropertiesMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;
    .locals 6

    .line 523
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->variableHeader()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;

    if-eqz v0, :cond_3

    .line 524
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 525
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v1

    .line 527
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessage;->variableHeader()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;

    .line 532
    sget-object v2, Lio/netty/handler/codec/mqtt/MqttVersion;->MQTT_5:Lio/netty/handler/codec/mqtt/MqttVersion;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    .line 533
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;->reasonCode()B

    move-result v0

    if-nez v0, :cond_0

    .line 534
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/handler/codec/mqtt/MqttProperties;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 535
    :cond_0
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v0

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    invoke-static {v0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeProperties(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 537
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v2

    add-int/2addr v2, v3

    move v4, v3

    goto :goto_0

    .line 539
    :cond_1
    sget-object v0, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    const/4 v2, 0x0

    move v4, v2

    .line 545
    :goto_0
    :try_start_0
    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v5

    add-int/2addr v5, v3

    .line 546
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v5, v2

    invoke-interface {p0, v5}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 547
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v1

    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 548
    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    if-eqz v4, :cond_2

    .line 550
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttReasonCodeAndPropertiesVariableHeader;->reasonCode()B

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 552
    :cond_2
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 556
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 557
    throw p0

    .line 559
    :cond_3
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeMessageWithOnlySingleByteFixedHeader(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0
.end method

.method private static encodeSubAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttSubAckMessage;)Lio/netty/buffer/ByteBuf;
    .locals 3

    .line 362
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 364
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v1

    .line 365
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;->idAndPropertiesVariableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    .line 363
    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 367
    :try_start_0
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    .line 368
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;->payload()Lio/netty/handler/codec/mqtt/MqttSubAckPayload;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttSubAckPayload;->grantedQoSLevels()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    .line 370
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 371
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v2, v1

    invoke-interface {p0, v2}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 372
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v2

    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v2

    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 373
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 374
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;->messageId()I

    move-result v1

    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 375
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 376
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckMessage;->payload()Lio/netty/handler/codec/mqtt/MqttSubAckPayload;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubAckPayload;->reasonCodes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 377
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 382
    :cond_0
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 383
    throw p0
.end method

.method private static encodeSubscribeMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;)Lio/netty/buffer/ByteBuf;
    .locals 8

    .line 256
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 258
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v1

    .line 259
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;->idAndPropertiesVariableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    .line 257
    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v1

    .line 262
    :try_start_0
    invoke-virtual {v1}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    .line 265
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v3

    .line 266
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    move-result-object v4

    .line 267
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribeMessage;->payload()Lio/netty/handler/codec/mqtt/MqttSubscribePayload;

    move-result-object p1

    .line 269
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribePayload;->topicSubscriptions()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;

    .line 270
    invoke-virtual {v7}, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;->topicName()Ljava/lang/String;

    move-result-object v7

    .line 271
    invoke-static {v7}, Lio/netty/buffer/ByteBufUtil;->utf8Bytes(Ljava/lang/CharSequence;)I

    move-result v7

    add-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v2, v6

    .line 277
    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    .line 279
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v5, v2

    invoke-interface {p0, v5}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 280
    invoke-static {v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v3

    invoke-virtual {p0, v3}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 281
    invoke-static {p0, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 284
    invoke-virtual {v4}, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;->messageId()I

    move-result v2

    .line 285
    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 286
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 289
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttSubscribePayload;->topicSubscriptions()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;

    .line 290
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;->topicName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeUnsafeUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V

    .line 291
    sget-object v3, Lio/netty/handler/codec/mqtt/MqttVersion;->MQTT_3_1_1:Lio/netty/handler/codec/mqtt/MqttVersion;

    if-eq v0, v3, :cond_4

    sget-object v3, Lio/netty/handler/codec/mqtt/MqttVersion;->MQTT_3_1:Lio/netty/handler/codec/mqtt/MqttVersion;

    if-ne v0, v3, :cond_1

    goto :goto_2

    .line 294
    :cond_1
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;->option()Lio/netty/handler/codec/mqtt/MqttSubscriptionOption;

    move-result-object v2

    .line 296
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttSubscriptionOption;->retainHandling()Lio/netty/handler/codec/mqtt/MqttSubscriptionOption$RetainedHandlingPolicy;

    move-result-object v3

    invoke-virtual {v3}, Lio/netty/handler/codec/mqtt/MqttSubscriptionOption$RetainedHandlingPolicy;->value()I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    .line 297
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttSubscriptionOption;->isRetainAsPublished()Z

    move-result v4

    if-eqz v4, :cond_2

    or-int/lit8 v3, v3, 0x8

    .line 300
    :cond_2
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttSubscriptionOption;->isNoLocal()Z

    move-result v4

    if-eqz v4, :cond_3

    or-int/lit8 v3, v3, 0x4

    .line 303
    :cond_3
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttSubscriptionOption;->qos()Lio/netty/handler/codec/mqtt/MqttQoS;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttQoS;->value()I

    move-result v2

    or-int/2addr v2, v3

    .line 305
    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    goto :goto_1

    .line 292
    :cond_4
    :goto_2
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttTopicSubscription;->qualityOfService()Lio/netty/handler/codec/mqtt/MqttQoS;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttQoS;->value()I

    move-result v2

    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 311
    :cond_5
    invoke-virtual {v1}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 312
    throw p0
.end method

.method private static encodeUnsubAckMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;)Lio/netty/buffer/ByteBuf;
    .locals 4

    .line 389
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    move-result-object v0

    instance-of v0, v0, Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;

    if-eqz v0, :cond_2

    .line 390
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 392
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v1

    .line 393
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;->idAndPropertiesVariableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    .line 391
    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 395
    :try_start_0
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    .line 396
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;->payload()Lio/netty/handler/codec/mqtt/MqttUnsubAckPayload;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    .line 397
    :cond_0
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttUnsubAckPayload;->unsubscribeReasonCodes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    :goto_0
    add-int/2addr v1, v3

    .line 399
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 400
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v3, v1

    invoke-interface {p0, v3}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 401
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v3

    invoke-static {v3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v3

    invoke-virtual {p0, v3}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 402
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 403
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubAckMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;->messageId()I

    move-result p1

    invoke-virtual {p0, p1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 404
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    if-eqz v2, :cond_1

    .line 407
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttUnsubAckPayload;->unsubscribeReasonCodes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Short;

    .line 408
    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 414
    :cond_1
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 415
    throw p0

    .line 417
    :cond_2
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    invoke-static {p0, p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodeMessageWithOnlySingleByteFixedHeaderAndMessageId(Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0
.end method

.method private static encodeUnsubscribeMessage(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;)Lio/netty/buffer/ByteBuf;
    .locals 7

    .line 318
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttCodecUtil;->getMqttVersion(Lio/netty/channel/ChannelHandlerContext;)Lio/netty/handler/codec/mqtt/MqttVersion;

    move-result-object v0

    .line 320
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v1

    .line 321
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;->idAndPropertiesVariableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;

    move-result-object v2

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttMessageIdAndPropertiesVariableHeader;->properties()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v2

    .line 319
    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encodePropertiesIfNeeded(Lio/netty/handler/codec/mqtt/MqttVersion;Lio/netty/buffer/ByteBufAllocator;Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    .line 324
    :try_start_0
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    .line 327
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;->fixedHeader()Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    move-result-object v2

    .line 328
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;->variableHeader()Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;

    move-result-object v3

    .line 329
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribeMessage;->payload()Lio/netty/handler/codec/mqtt/MqttUnsubscribePayload;

    move-result-object p1

    .line 331
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribePayload;->topics()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 332
    invoke-static {v6}, Lio/netty/buffer/ByteBufUtil;->utf8Bytes(Ljava/lang/CharSequence;)I

    move-result v6

    add-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    goto :goto_0

    :cond_0
    add-int/2addr v1, v5

    .line 337
    invoke-static {v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getVariableLengthInt(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 339
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p0

    add-int/2addr v4, v1

    invoke-interface {p0, v4}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p0

    .line 340
    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I

    move-result v2

    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 341
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V

    .line 344
    invoke-virtual {v3}, Lio/netty/handler/codec/mqtt/MqttMessageIdVariableHeader;->messageId()I

    move-result v1

    .line 345
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    .line 346
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 349
    invoke-virtual {p1}, Lio/netty/handler/codec/mqtt/MqttUnsubscribePayload;->topics()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 350
    invoke-static {p0, v1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->writeUnsafeUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 355
    :cond_1
    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 356
    throw p0
.end method

.method private static getConnVariableHeaderFlag(Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;)I
    .locals 2

    .line 213
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasUserName()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x80

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 216
    :goto_0
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->hasPassword()Z

    move-result v1

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x40

    .line 219
    :cond_1
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isWillRetain()Z

    move-result v1

    if-eqz v1, :cond_2

    or-int/lit8 v0, v0, 0x20

    .line 222
    :cond_2
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->willQos()I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    shl-int/lit8 v1, v1, 0x3

    or-int/2addr v0, v1

    .line 223
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isWillFlag()Z

    move-result v1

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x4

    .line 226
    :cond_3
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttConnectVariableHeader;->isCleanSession()Z

    move-result p0

    if-eqz p0, :cond_4

    or-int/lit8 v0, v0, 0x2

    :cond_4
    return v0
.end method

.method private static getFixedHeaderByte1(Lio/netty/handler/codec/mqtt/MqttFixedHeader;)I
    .locals 2

    .line 674
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->messageType()Lio/netty/handler/codec/mqtt/MqttMessageType;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/handler/codec/mqtt/MqttMessageType;->value()I

    move-result v0

    shl-int/lit8 v0, v0, 0x4

    or-int/lit8 v0, v0, 0x0

    .line 675
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->isDup()Z

    move-result v1

    if-eqz v1, :cond_0

    or-int/lit8 v0, v0, 0x8

    .line 678
    :cond_0
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->qosLevel()Lio/netty/handler/codec/mqtt/MqttQoS;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/mqtt/MqttQoS;->value()I

    move-result v1

    shl-int/lit8 v1, v1, 0x1

    or-int/2addr v0, v1

    .line 679
    invoke-virtual {p0}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;->isRetain()Z

    move-result p0

    if-eqz p0, :cond_1

    or-int/lit8 v0, v0, 0x1

    :cond_1
    return v0
.end method

.method private static getVariableLengthInt(I)I
    .locals 1

    const/4 v0, 0x0

    .line 735
    :cond_0
    div-int/lit16 p0, p0, 0x80

    add-int/lit8 v0, v0, 0x1

    if-gtz p0, :cond_0

    return v0
.end method

.method private static nullableMaxUtf8Bytes(Ljava/lang/String;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 701
    :cond_0
    invoke-static {p0}, Lio/netty/buffer/ByteBufUtil;->utf8MaxBytes(Ljava/lang/CharSequence;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static nullableUtf8Bytes(Ljava/lang/String;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 697
    :cond_0
    invoke-static {p0}, Lio/netty/buffer/ByteBufUtil;->utf8Bytes(Ljava/lang/CharSequence;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static writeEagerUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V
    .locals 3

    .line 714
    invoke-static {p1}, Lio/netty/handler/codec/mqtt/MqttEncoder;->nullableMaxUtf8Bytes(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    .line 715
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->ensureWritable(I)Lio/netty/buffer/ByteBuf;

    .line 716
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v1

    add-int/lit8 v2, v1, 0x2

    .line 718
    invoke-virtual {p0, v2}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    if-eqz p1, :cond_0

    .line 719
    invoke-static {p0, p1, v0}, Lio/netty/buffer/ByteBufUtil;->reserveAndWriteUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 720
    :goto_0
    invoke-virtual {p0, v1, p1}, Lio/netty/buffer/ByteBuf;->setShort(II)Lio/netty/buffer/ByteBuf;

    return-void
.end method

.method private static writeExactUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;I)V
    .locals 1

    add-int/lit8 v0, p2, 0x2

    .line 705
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->ensureWritable(I)Lio/netty/buffer/ByteBuf;

    .line 706
    invoke-virtual {p0, p2}, Lio/netty/buffer/ByteBuf;->writeShort(I)Lio/netty/buffer/ByteBuf;

    if-lez p2, :cond_0

    .line 708
    invoke-static {p0, p1, p2}, Lio/netty/buffer/ByteBufUtil;->reserveAndWriteUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;I)I

    :cond_0
    return-void
.end method

.method private static writeUnsafeUTF8String(Lio/netty/buffer/ByteBuf;Ljava/lang/String;)V
    .locals 2

    .line 724
    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    .line 727
    invoke-virtual {p0, v1}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 728
    invoke-static {p0, p1, v1}, Lio/netty/buffer/ByteBufUtil;->reserveAndWriteUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;I)I

    move-result v1

    .line 729
    :cond_0
    invoke-virtual {p0, v0, v1}, Lio/netty/buffer/ByteBuf;->setShort(II)Lio/netty/buffer/ByteBuf;

    return-void
.end method

.method private static writeVariableLengthInt(Lio/netty/buffer/ByteBuf;I)V
    .locals 1

    .line 687
    :cond_0
    rem-int/lit16 v0, p1, 0x80

    .line 688
    div-int/lit16 p1, p1, 0x80

    if-lez p1, :cond_1

    or-int/lit16 v0, v0, 0x80

    .line 692
    :cond_1
    invoke-virtual {p0, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    if-gtz p1, :cond_0

    return-void
.end method


# virtual methods
.method protected encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/handler/codec/mqtt/MqttMessage;",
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

    .line 51
    invoke-static {p1, p2}, Lio/netty/handler/codec/mqtt/MqttEncoder;->doEncode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected bridge synthetic encode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    check-cast p2, Lio/netty/handler/codec/mqtt/MqttMessage;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/mqtt/MqttEncoder;->encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/mqtt/MqttMessage;Ljava/util/List;)V

    return-void
.end method
