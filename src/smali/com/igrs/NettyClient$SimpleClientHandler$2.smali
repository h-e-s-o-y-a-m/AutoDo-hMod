.class Lcom/igrs/NettyClient$SimpleClientHandler$2;
.super Ljava/lang/Object;
.source "NettyClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/NettyClient$SimpleClientHandler;->reconnectionAsync(Lio/netty/channel/ChannelHandlerContext;)V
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

    .line 559
    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler$2;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "NettyClient 1s\u4e4b\u540e\u91cd\u65b0\u5efa\u7acb\u8fde\u63a5"

    .line 562
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 563
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/event/TcpEvent;

    const/16 v2, 0x2760

    invoke-direct {v1, v2}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 564
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler$2;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    iget-object v0, v0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$200(Lcom/igrs/NettyClient;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler$2;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    iget-object v0, v0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$000(Lcom/igrs/NettyClient;)Lio/netty/channel/Channel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler$2;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    iget-object v0, v0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$000(Lcom/igrs/NettyClient;)Lio/netty/channel/Channel;

    move-result-object v0

    invoke-interface {v0}, Lio/netty/channel/Channel;->isActive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 565
    :cond_0
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler$2;->this$1:Lcom/igrs/NettyClient$SimpleClientHandler;

    iget-object v0, v0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-virtual {v0}, Lcom/igrs/NettyClient;->connectAsync()V

    :cond_1
    return-void
.end method
