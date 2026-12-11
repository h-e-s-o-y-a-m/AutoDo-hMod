.class public final Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;
.super Lio/netty/handler/codec/LengthFieldBasedFrameDecoder;
.source "TcpDnsQueryDecoder.java"


# instance fields
.field private final decoder:Lio/netty/handler/codec/dns/DnsRecordDecoder;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    sget-object v0, Lio/netty/handler/codec/dns/DnsRecordDecoder;->DEFAULT:Lio/netty/handler/codec/dns/DnsRecordDecoder;

    const v1, 0xffff

    invoke-direct {p0, v0, v1}, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;-><init>(Lio/netty/handler/codec/dns/DnsRecordDecoder;I)V

    return-void
.end method

.method public constructor <init>(Lio/netty/handler/codec/dns/DnsRecordDecoder;I)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x2

    move-object v0, p0

    move v1, p2

    .line 39
    invoke-direct/range {v0 .. v5}, Lio/netty/handler/codec/LengthFieldBasedFrameDecoder;-><init>(IIIII)V

    const-string p2, "decoder"

    .line 40
    invoke-static {p1, p2}, Lio/netty/util/internal/ObjectUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/dns/DnsRecordDecoder;

    iput-object p1, p0, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;->decoder:Lio/netty/handler/codec/dns/DnsRecordDecoder;

    return-void
.end method


# virtual methods
.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-super {p0, p1, p2}, Lio/netty/handler/codec/LengthFieldBasedFrameDecoder;->decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/buffer/ByteBuf;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 50
    :cond_0
    iget-object p2, p0, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;->decoder:Lio/netty/handler/codec/dns/DnsRecordDecoder;

    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->slice()Lio/netty/buffer/ByteBuf;

    move-result-object p1

    new-instance v0, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder$1;

    invoke-direct {v0, p0}, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder$1;-><init>(Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;)V

    invoke-static {p2, p1, v0}, Lio/netty/handler/codec/dns/DnsMessageUtil;->decodeDnsQuery(Lio/netty/handler/codec/dns/DnsRecordDecoder;Lio/netty/buffer/ByteBuf;Lio/netty/handler/codec/dns/DnsMessageUtil$DnsQueryFactory;)Lio/netty/handler/codec/dns/DnsQuery;

    move-result-object p1

    return-object p1
.end method
