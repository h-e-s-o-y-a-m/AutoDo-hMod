.class Lcom/igrs/NettyClient$SimpleClientHandler$1;
.super Ljava/lang/Object;
.source "NettyClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/NettyClient$SimpleClientHandler;->channelUnregistered(Lio/netty/channel/ChannelHandlerContext;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/NettyClient$SimpleClientHandler;


# direct methods
.method constructor <init>(Lcom/igrs/NettyClient$SimpleClientHandler;)V
    .locals 0

    .line 503
    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler$1;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const-string v0, "NettyClient Reconnecting to Solr Server [{}:{}]"

    .line 506
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method
