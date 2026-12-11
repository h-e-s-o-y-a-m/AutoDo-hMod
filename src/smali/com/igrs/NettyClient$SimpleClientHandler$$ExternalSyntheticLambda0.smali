.class public final synthetic Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/netty/util/concurrent/GenericFutureListener;


# instance fields
.field public final synthetic f$0:Lcom/igrs/NettyClient$SimpleClientHandler;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Lio/netty/channel/ChannelHandlerContext;


# direct methods
.method public synthetic constructor <init>(Lcom/igrs/NettyClient$SimpleClientHandler;Ljava/lang/Object;Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$0:Lcom/igrs/NettyClient$SimpleClientHandler;

    iput-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$2:Lio/netty/channel/ChannelHandlerContext;

    return-void
.end method


# virtual methods
.method public final operationComplete(Lio/netty/util/concurrent/Future;)V
    .locals 3

    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$0:Lcom/igrs/NettyClient$SimpleClientHandler;

    iget-object v1, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;->f$2:Lio/netty/channel/ChannelHandlerContext;

    invoke-virtual {v0, v1, v2, p1}, Lcom/igrs/NettyClient$SimpleClientHandler;->lambda$userEventTriggered$0$com-igrs-NettyClient$SimpleClientHandler(Ljava/lang/Object;Lio/netty/channel/ChannelHandlerContext;Lio/netty/util/concurrent/Future;)V

    return-void
.end method
