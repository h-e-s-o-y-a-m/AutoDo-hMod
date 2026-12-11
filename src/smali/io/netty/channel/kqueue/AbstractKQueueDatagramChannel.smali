.class abstract Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;
.super Lio/netty/channel/kqueue/AbstractKQueueChannel;
.source "AbstractKQueueDatagramChannel.java"


# static fields
.field private static final METADATA:Lio/netty/channel/ChannelMetadata;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Lio/netty/channel/ChannelMetadata;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lio/netty/channel/ChannelMetadata;-><init>(Z)V

    sput-object v0, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->METADATA:Lio/netty/channel/ChannelMetadata;

    return-void
.end method

.method constructor <init>(Lio/netty/channel/Channel;Lio/netty/channel/kqueue/BsdSocket;Z)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lio/netty/channel/kqueue/AbstractKQueueChannel;-><init>(Lio/netty/channel/Channel;Lio/netty/channel/kqueue/BsdSocket;Z)V

    return-void
.end method


# virtual methods
.method protected doWrite(Lio/netty/channel/ChannelOutboundBuffer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->maxMessagesPerWrite()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-lez v0, :cond_3

    .line 43
    invoke-virtual {p1}, Lio/netty/channel/ChannelOutboundBuffer;->current()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 50
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->config()Lio/netty/channel/kqueue/KQueueChannelConfig;

    move-result-object v3

    invoke-virtual {v3}, Lio/netty/channel/kqueue/KQueueChannelConfig;->getWriteSpinCount()I

    move-result v3

    :goto_1
    if-lez v3, :cond_2

    .line 51
    invoke-virtual {p0, v2}, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->doWriteMessage(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_3

    .line 58
    invoke-virtual {p1}, Lio/netty/channel/ChannelOutboundBuffer;->remove()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :catch_0
    move-exception v1

    add-int/lit8 v0, v0, -0x1

    .line 69
    invoke-virtual {p1, v1}, Lio/netty/channel/ChannelOutboundBuffer;->remove(Ljava/lang/Throwable;)Z

    goto :goto_0

    .line 74
    :cond_3
    :goto_3
    invoke-virtual {p1}, Lio/netty/channel/ChannelOutboundBuffer;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->writeFilter(Z)V

    return-void
.end method

.method protected abstract doWriteMessage(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public metadata()Lio/netty/channel/ChannelMetadata;
    .locals 1

    .line 34
    sget-object v0, Lio/netty/channel/kqueue/AbstractKQueueDatagramChannel;->METADATA:Lio/netty/channel/ChannelMetadata;

    return-object v0
.end method
