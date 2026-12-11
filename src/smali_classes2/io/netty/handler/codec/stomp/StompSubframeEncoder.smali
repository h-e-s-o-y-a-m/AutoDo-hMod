.class public Lio/netty/handler/codec/stomp/StompSubframeEncoder;
.super Lio/netty/handler/codec/MessageToMessageEncoder;
.source "StompSubframeEncoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToMessageEncoder<",
        "Lio/netty/handler/codec/stomp/StompSubframe;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_LOAD_FACTOR:F = 0.75f

.field private static final ESCAPE_HEADER_KEY_CACHE:Lio/netty/util/concurrent/FastThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/concurrent/FastThreadLocal<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ESCAPE_HEADER_KEY_CACHE_LIMIT:I = 0x20


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    new-instance v0, Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;

    invoke-direct {v0}, Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;-><init>()V

    sput-object v0, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->ESCAPE_HEADER_KEY_CACHE:Lio/netty/util/concurrent/FastThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToMessageEncoder;-><init>()V

    return-void
.end method

.method private static encodeContent(Lio/netty/handler/codec/stomp/StompContentSubframe;Lio/netty/channel/ChannelHandlerContext;)Lio/netty/buffer/ByteBuf;
    .locals 1

    .line 200
    instance-of v0, p0, Lio/netty/handler/codec/stomp/LastStompContentSubframe;

    if-eqz v0, :cond_0

    .line 201
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompContentSubframe;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-interface {p1, v0}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    .line 202
    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompContentSubframe;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p0

    invoke-virtual {p1, p0}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    const/4 p0, 0x0

    .line 203
    invoke-virtual {p1, p0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    return-object p1

    .line 207
    :cond_0
    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompContentSubframe;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p0

    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->retain()Lio/netty/buffer/ByteBuf;

    move-result-object p0

    return-object p0
.end method

.method private encodeFullFrame(Lio/netty/handler/codec/stomp/StompFrame;Lio/netty/channel/ChannelHandlerContext;)Lio/netty/buffer/ByteBuf;
    .locals 2

    .line 159
    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v0

    .line 160
    invoke-interface {p2}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p2

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->headersSubFrameSize(Lio/netty/handler/codec/stomp/StompHeadersSubframe;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-interface {p2, v1}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p2

    .line 161
    invoke-static {p1, p2}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->encodeHeaders(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)V

    if-lez v0, :cond_0

    .line 164
    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    :cond_0
    const/4 p1, 0x0

    .line 167
    invoke-virtual {p2, p1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    return-object p1
.end method

.method private static encodeHeaders(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)V
    .locals 6

    .line 171
    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompHeadersSubframe;->command()Lio/netty/handler/codec/stomp/StompCommand;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Lio/netty/handler/codec/stomp/StompCommand;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/netty/buffer/ByteBufUtil;->writeUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;)I

    const/16 v1, 0xa

    .line 173
    invoke-virtual {p1, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 175
    invoke-static {v0}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->shouldEscape(Lio/netty/handler/codec/stomp/StompCommand;)Z

    move-result v0

    .line 176
    sget-object v2, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->ESCAPE_HEADER_KEY_CACHE:Lio/netty/util/concurrent/FastThreadLocal;

    invoke-virtual {v2}, Lio/netty/util/concurrent/FastThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/LinkedHashMap;

    .line 177
    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompHeadersSubframe;->headers()Lio/netty/handler/codec/stomp/StompHeaders;

    move-result-object p0

    invoke-interface {p0}, Lio/netty/handler/codec/stomp/StompHeaders;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 178
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_0

    .line 182
    invoke-static {v4}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escape(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 183
    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    move-object v4, v5

    .line 188
    :cond_1
    invoke-static {p1, v4}, Lio/netty/buffer/ByteBufUtil;->writeUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;)I

    const/16 v4, 0x3a

    .line 189
    invoke-virtual {p1, v4}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 191
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v3}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escape(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 192
    :cond_2
    invoke-static {p1, v3}, Lio/netty/buffer/ByteBufUtil;->writeUtf8(Lio/netty/buffer/ByteBuf;Ljava/lang/CharSequence;)I

    .line 193
    invoke-virtual {p1, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    goto :goto_0

    .line 196
    :cond_3
    invoke-virtual {p1, v1}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    return-void
.end method

.method private static escape(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 216
    :goto_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 217
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x5c

    if-ne v2, v3, :cond_0

    .line 219
    invoke-static {v0, p0, v1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escapeBuilder(Lio/netty/util/internal/AppendableCharSequence;Ljava/lang/CharSequence;I)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    const-string v2, "\\\\"

    .line 220
    invoke-virtual {v0, v2}, Lio/netty/util/internal/AppendableCharSequence;->append(Ljava/lang/CharSequence;)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_0
    const/16 v3, 0x3a

    if-ne v2, v3, :cond_1

    .line 222
    invoke-static {v0, p0, v1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escapeBuilder(Lio/netty/util/internal/AppendableCharSequence;Ljava/lang/CharSequence;I)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    const-string v2, "\\c"

    .line 223
    invoke-virtual {v0, v2}, Lio/netty/util/internal/AppendableCharSequence;->append(Ljava/lang/CharSequence;)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_1
    const/16 v3, 0xa

    if-ne v2, v3, :cond_2

    .line 225
    invoke-static {v0, p0, v1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escapeBuilder(Lio/netty/util/internal/AppendableCharSequence;Ljava/lang/CharSequence;I)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    const-string v2, "\\n"

    .line 226
    invoke-virtual {v0, v2}, Lio/netty/util/internal/AppendableCharSequence;->append(Ljava/lang/CharSequence;)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_2
    const/16 v3, 0xd

    if-ne v2, v3, :cond_3

    .line 228
    invoke-static {v0, p0, v1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->escapeBuilder(Lio/netty/util/internal/AppendableCharSequence;Ljava/lang/CharSequence;I)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    const-string v2, "\\r"

    .line 229
    invoke-virtual {v0, v2}, Lio/netty/util/internal/AppendableCharSequence;->append(Ljava/lang/CharSequence;)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 231
    invoke-virtual {v0, v2}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_6

    move-object p0, v0

    :cond_6
    return-object p0
.end method

.method private static escapeBuilder(Lio/netty/util/internal/AppendableCharSequence;Ljava/lang/CharSequence;I)Lio/netty/util/internal/AppendableCharSequence;
    .locals 1

    if-eqz p0, :cond_0

    return-object p0

    .line 245
    :cond_0
    new-instance p0, Lio/netty/util/internal/AppendableCharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    invoke-direct {p0, v0}, Lio/netty/util/internal/AppendableCharSequence;-><init>(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lio/netty/util/internal/AppendableCharSequence;->append(Ljava/lang/CharSequence;II)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object p0

    return-object p0
.end method

.method private static shouldEscape(Lio/netty/handler/codec/stomp/StompCommand;)Z
    .locals 1

    .line 211
    sget-object v0, Lio/netty/handler/codec/stomp/StompCommand;->CONNECT:Lio/netty/handler/codec/stomp/StompCommand;

    if-eq p0, v0, :cond_0

    sget-object v0, Lio/netty/handler/codec/stomp/StompCommand;->CONNECTED:Lio/netty/handler/codec/stomp/StompCommand;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method protected convertContentSubFrame(Lio/netty/handler/codec/stomp/StompContentSubframe;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;
    .locals 0

    return-object p2
.end method

.method protected convertFullFrame(Lio/netty/handler/codec/stomp/StompFrame;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;
    .locals 0

    return-object p2
.end method

.method protected convertHeadersSubFrame(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;
    .locals 0

    return-object p2
.end method

.method protected encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/stomp/StompSubframe;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/handler/codec/stomp/StompSubframe;",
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

    .line 96
    instance-of v0, p2, Lio/netty/handler/codec/stomp/StompFrame;

    if-eqz v0, :cond_0

    .line 97
    check-cast p2, Lio/netty/handler/codec/stomp/StompFrame;

    .line 98
    invoke-direct {p0, p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->encodeFullFrame(Lio/netty/handler/codec/stomp/StompFrame;Lio/netty/channel/ChannelHandlerContext;)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    .line 100
    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->convertFullFrame(Lio/netty/handler/codec/stomp/StompFrame;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 101
    :cond_0
    instance-of v0, p2, Lio/netty/handler/codec/stomp/StompHeadersSubframe;

    if-eqz v0, :cond_1

    .line 102
    check-cast p2, Lio/netty/handler/codec/stomp/StompHeadersSubframe;

    .line 103
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-virtual {p0, p2}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->headersSubFrameSize(Lio/netty/handler/codec/stomp/StompHeadersSubframe;)I

    move-result v0

    invoke-interface {p1, v0}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    .line 104
    invoke-static {p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->encodeHeaders(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)V

    .line 106
    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->convertHeadersSubFrame(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 107
    :cond_1
    instance-of v0, p2, Lio/netty/handler/codec/stomp/StompContentSubframe;

    if-eqz v0, :cond_2

    .line 108
    check-cast p2, Lio/netty/handler/codec/stomp/StompContentSubframe;

    .line 109
    invoke-static {p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->encodeContent(Lio/netty/handler/codec/stomp/StompContentSubframe;Lio/netty/channel/ChannelHandlerContext;)Lio/netty/buffer/ByteBuf;

    move-result-object p1

    .line 111
    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->convertContentSubFrame(Lio/netty/handler/codec/stomp/StompContentSubframe;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method protected bridge synthetic encode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    check-cast p2, Lio/netty/handler/codec/stomp/StompSubframe;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/stomp/StompSubframeEncoder;->encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/stomp/StompSubframe;Ljava/util/List;)V

    return-void
.end method

.method protected headersSubFrameSize(Lio/netty/handler/codec/stomp/StompHeadersSubframe;)I
    .locals 1

    .line 150
    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompHeadersSubframe;->headers()Lio/netty/handler/codec/stomp/StompHeaders;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompHeaders;->size()I

    move-result p1

    mul-int/lit8 p1, p1, 0x22

    add-int/lit8 p1, p1, 0x30

    const/16 v0, 0x80

    if-ge p1, v0, :cond_0

    return v0

    :cond_0
    const/16 v0, 0x100

    .line 155
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method
