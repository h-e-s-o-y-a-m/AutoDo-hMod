.class public final synthetic Lcom/igrs/NettyClient$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/netty/channel/ChannelFutureListener;


# instance fields
.field public final synthetic f$0:Lcom/igrs/NettyClient;


# direct methods
.method public synthetic constructor <init>(Lcom/igrs/NettyClient;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda3;->f$0:Lcom/igrs/NettyClient;

    return-void
.end method


# virtual methods
.method public final operationComplete(Lio/netty/util/concurrent/Future;)V
    .locals 1

    iget-object v0, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda3;->f$0:Lcom/igrs/NettyClient;

    check-cast p1, Lio/netty/channel/ChannelFuture;

    invoke-virtual {v0, p1}, Lcom/igrs/NettyClient;->lambda$connectAsync$0$com-igrs-NettyClient(Lio/netty/channel/ChannelFuture;)V

    return-void
.end method
