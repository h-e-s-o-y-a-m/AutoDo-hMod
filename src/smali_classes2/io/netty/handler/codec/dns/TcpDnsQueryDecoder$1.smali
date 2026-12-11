.class Lio/netty/handler/codec/dns/TcpDnsQueryDecoder$1;
.super Ljava/lang/Object;
.source "TcpDnsQueryDecoder.java"

# interfaces
.implements Lio/netty/handler/codec/dns/DnsMessageUtil$DnsQueryFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;->decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;


# direct methods
.method constructor <init>(Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lio/netty/handler/codec/dns/TcpDnsQueryDecoder$1;->this$0:Lio/netty/handler/codec/dns/TcpDnsQueryDecoder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newQuery(ILio/netty/handler/codec/dns/DnsOpCode;)Lio/netty/handler/codec/dns/DnsQuery;
    .locals 1

    .line 53
    new-instance v0, Lio/netty/handler/codec/dns/DefaultDnsQuery;

    invoke-direct {v0, p1, p2}, Lio/netty/handler/codec/dns/DefaultDnsQuery;-><init>(ILio/netty/handler/codec/dns/DnsOpCode;)V

    return-object v0
.end method
