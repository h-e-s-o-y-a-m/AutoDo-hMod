.class Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder$1;
.super Ljava/lang/Object;
.source "DatagramDnsQueryDecoder.java"

# interfaces
.implements Lio/netty/handler/codec/dns/DnsMessageUtil$DnsQueryFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder;->decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/channel/socket/DatagramPacket;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder;

.field final synthetic val$packet:Lio/netty/channel/socket/DatagramPacket;


# direct methods
.method constructor <init>(Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder;Lio/netty/channel/socket/DatagramPacket;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder$1;->this$0:Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder;

    iput-object p2, p0, Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder$1;->val$packet:Lio/netty/channel/socket/DatagramPacket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newQuery(ILio/netty/handler/codec/dns/DnsOpCode;)Lio/netty/handler/codec/dns/DnsQuery;
    .locals 3

    .line 57
    new-instance v0, Lio/netty/handler/codec/dns/DatagramDnsQuery;

    iget-object v1, p0, Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder$1;->val$packet:Lio/netty/channel/socket/DatagramPacket;

    invoke-virtual {v1}, Lio/netty/channel/socket/DatagramPacket;->sender()Ljava/net/SocketAddress;

    move-result-object v1

    check-cast v1, Ljava/net/InetSocketAddress;

    iget-object v2, p0, Lio/netty/handler/codec/dns/DatagramDnsQueryDecoder$1;->val$packet:Lio/netty/channel/socket/DatagramPacket;

    invoke-virtual {v2}, Lio/netty/channel/socket/DatagramPacket;->recipient()Ljava/net/SocketAddress;

    move-result-object v2

    check-cast v2, Ljava/net/InetSocketAddress;

    invoke-direct {v0, v1, v2, p1, p2}, Lio/netty/handler/codec/dns/DatagramDnsQuery;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ILio/netty/handler/codec/dns/DnsOpCode;)V

    return-object v0
.end method
