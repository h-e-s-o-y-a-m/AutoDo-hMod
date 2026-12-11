.class final Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;
.super Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;
.source "StompSubframeDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/stomp/StompSubframeDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HeaderParser"
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private shouldUnescape:Z

.field private unescapeInProgress:Z

.field private valid:Z

.field private final validateHeaders:Z


# direct methods
.method constructor <init>(Lio/netty/util/internal/AppendableCharSequence;IZ)V
    .locals 0

    .line 346
    invoke-direct {p0, p1, p2}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;-><init>(Lio/netty/util/internal/AppendableCharSequence;I)V

    .line 347
    iput-boolean p3, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->validateHeaders:Z

    return-void
.end method

.method private static shouldUnescape(Lio/netty/handler/codec/stomp/StompCommand;)Z
    .locals 1

    .line 436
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
.method protected appendTo(Lio/netty/util/internal/AppendableCharSequence;C)V
    .locals 3

    .line 393
    iget-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->shouldUnescape:Z

    if-nez v0, :cond_0

    .line 394
    invoke-super {p0, p1, p2}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->appendTo(Lio/netty/util/internal/AppendableCharSequence;C)V

    return-void

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x5c

    if-ne p2, v1, :cond_2

    .line 399
    iget-boolean v1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    if-eqz v1, :cond_1

    .line 400
    invoke-super {p0, p1, p2}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->appendTo(Lio/netty/util/internal/AppendableCharSequence;C)V

    .line 401
    iput-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 403
    iput-boolean p1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    :goto_0
    return-void

    .line 408
    :cond_2
    iget-boolean v2, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    if-eqz v2, :cond_6

    const/16 v2, 0x63

    if-ne p2, v2, :cond_3

    const/16 p2, 0x3a

    .line 410
    invoke-virtual {p1, p2}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_3
    const/16 v2, 0x72

    if-ne p2, v2, :cond_4

    const/16 p2, 0xd

    .line 412
    invoke-virtual {p1, p2}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    goto :goto_1

    :cond_4
    const/16 v2, 0x6e

    if-ne p2, v2, :cond_5

    const/16 p2, 0xa

    .line 414
    invoke-virtual {p1, p2}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    .line 420
    :goto_1
    iput-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    return-void

    .line 416
    :cond_5
    invoke-virtual {p1, v1}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    invoke-virtual {v0, p2}, Lio/netty/util/internal/AppendableCharSequence;->append(C)Lio/netty/util/internal/AppendableCharSequence;

    .line 417
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received an invalid escape header sequence \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x27

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 424
    :cond_6
    invoke-super {p0, p1, p2}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->appendTo(Lio/netty/util/internal/AppendableCharSequence;C)V

    return-void
.end method

.method parseHeader(Lio/netty/handler/codec/stomp/StompHeadersSubframe;Lio/netty/buffer/ByteBuf;)Z
    .locals 2

    .line 351
    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompHeadersSubframe;->command()Lio/netty/handler/codec/stomp/StompCommand;

    move-result-object v0

    invoke-static {v0}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->shouldUnescape(Lio/netty/handler/codec/stomp/StompCommand;)Z

    move-result v0

    iput-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->shouldUnescape:Z

    .line 352
    invoke-super {p0, p2}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->parse(Lio/netty/buffer/ByteBuf;)Lio/netty/util/internal/AppendableCharSequence;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 353
    iget-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p2}, Lio/netty/util/internal/AppendableCharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 357
    :cond_0
    iget-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->valid:Z

    if-eqz v0, :cond_1

    .line 358
    invoke-interface {p1}, Lio/netty/handler/codec/stomp/StompHeadersSubframe;->headers()Lio/netty/handler/codec/stomp/StompHeaders;

    move-result-object p1

    iget-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    invoke-virtual {p2}, Lio/netty/util/internal/AppendableCharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Lio/netty/handler/codec/stomp/StompHeaders;->add(Ljava/lang/Object;Ljava/lang/Object;)Lio/netty/handler/codec/Headers;

    goto :goto_0

    .line 359
    :cond_1
    iget-boolean p1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->validateHeaders:Z

    if-eqz p1, :cond_3

    .line 360
    iget-object p1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 361
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received an invalid header line \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v0, 0x27

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 363
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 364
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "a header value or name contains a prohibited character \':\', "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public process(B)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x3a

    if-ne p1, v0, :cond_2

    .line 373
    iget-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 374
    invoke-virtual {p0}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->charSequence()Lio/netty/util/internal/AppendableCharSequence;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Lio/netty/util/internal/AppendableCharSequence;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 376
    invoke-virtual {v0}, Lio/netty/util/internal/AppendableCharSequence;->length()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lio/netty/util/internal/AppendableCharSequence;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    .line 377
    invoke-virtual {v0}, Lio/netty/util/internal/AppendableCharSequence;->reset()V

    const/4 p1, 0x1

    .line 378
    iput-boolean p1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->valid:Z

    return p1

    :cond_0
    const-string v0, ""

    .line 381
    iput-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    goto :goto_0

    .line 384
    :cond_1
    iput-boolean v1, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->valid:Z

    .line 388
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->process(B)Z

    move-result p1

    return p1
.end method

.method protected reset()V
    .locals 1

    const/4 v0, 0x0

    .line 429
    iput-object v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 430
    iput-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->valid:Z

    .line 431
    iput-boolean v0, p0, Lio/netty/handler/codec/stomp/StompSubframeDecoder$HeaderParser;->unescapeInProgress:Z

    .line 432
    invoke-super {p0}, Lio/netty/handler/codec/stomp/StompSubframeDecoder$Utf8LineParser;->reset()V

    return-void
.end method
