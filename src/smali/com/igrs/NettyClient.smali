.class public Lcom/igrs/NettyClient;
.super Ljava/lang/Object;
.source "NettyClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/NettyClient$SimpleClientHandler;
    }
.end annotation


# static fields
.field private static instance:Lcom/igrs/NettyClient;


# instance fields
.field private bootstrap:Lio/netty/bootstrap/Bootstrap;

.field private c_index:I

.field private callback:Lcom/igrs/tcp/TcpStateCallback;

.field private volatile channelFuture:Lio/netty/channel/ChannelFuture;

.field private volatile clientChannel:Lio/netty/channel/Channel;

.field private controlType:I

.field private delay:I

.field public dev_mac:Ljava/lang/String;

.field public host:Ljava/lang/String;

.field private index:I

.field public isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isExit:Z

.field private isReportHid:Z

.field private lostTime:J

.field private my_dev_id:Ljava/lang/String;

.field private my_dev_mac:Ljava/lang/String;

.field private my_dev_name:Ljava/lang/String;

.field private port:I

.field private reTime:J

.field private tcp_index:J

.field private final version:Ljava/lang/String;

.field private video_count:I

.field private video_time:J

.field private workerGroup:Lio/netty/channel/EventLoopGroup;


# direct methods
.method private constructor <init>()V
    .locals 1

    const/16 v0, 0xa

    .line 99
    invoke-direct {p0, v0}, Lcom/igrs/NettyClient;-><init>(I)V

    return-void
.end method

.method private constructor <init>(I)V
    .locals 5

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 60
    iput-wide v0, p0, Lcom/igrs/NettyClient;->lostTime:J

    const/4 v2, 0x1

    .line 112
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 67
    iput-boolean v2, p0, Lcom/igrs/NettyClient;->isReportHid:Z

    const-string v2, ""

    .line 69
    iput-object v2, p0, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    const/4 v2, 0x0

    .line 70
    iput-boolean v2, p0, Lcom/igrs/NettyClient;->isExit:Z

    .line 72
    iput v2, p0, Lcom/igrs/NettyClient;->index:I

    .line 83
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 85
    iput v2, p0, Lcom/igrs/NettyClient;->c_index:I

    .line 127
    iput v2, p0, Lcom/igrs/NettyClient;->delay:I

    .line 128
    iput-wide v0, p0, Lcom/igrs/NettyClient;->reTime:J

    const/4 v4, 0x2

    .line 129
    iput v4, p0, Lcom/igrs/NettyClient;->controlType:I

    .line 326
    iput-wide v0, p0, Lcom/igrs/NettyClient;->tcp_index:J

    const-string v0, "1.1.1201"

    .line 327
    iput-object v0, p0, Lcom/igrs/NettyClient;->version:Ljava/lang/String;

    .line 104
    new-instance v0, Lio/netty/channel/nio/NioEventLoopGroup;

    if-lez p1, :cond_0

    invoke-direct {v0, p1}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>(I)V

    goto :goto_0

    :cond_0
    invoke-direct {v0}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>()V

    :goto_0
    iput-object v0, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    .line 105
    new-instance p1, Lio/netty/bootstrap/Bootstrap;

    invoke-direct {p1}, Lio/netty/bootstrap/Bootstrap;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    .line 106
    iget-object v0, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    invoke-virtual {p1, v0}, Lio/netty/bootstrap/Bootstrap;->group(Lio/netty/channel/EventLoopGroup;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    const-class v0, Lio/netty/channel/socket/nio/NioSocketChannel;

    .line 107
    invoke-virtual {p1, v0}, Lio/netty/bootstrap/Bootstrap;->channel(Ljava/lang/Class;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->SO_BACKLOG:Lio/netty/channel/ChannelOption;

    const/16 v1, 0x400

    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->SO_SNDBUF:Lio/netty/channel/ChannelOption;

    const/high16 v1, 0x4000000

    # autodofix: SO_SNDBUF 512 KB вместо 64 МБ — меньше устаревших кадров в очереди
    const/high16 v4, 0x80000

    .line 109
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->SO_RCVBUF:Lio/netty/channel/ChannelOption;

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->SO_TIMEOUT:Lio/netty/channel/ChannelOption;

    const/16 v1, 0x7d0

    .line 111
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->SO_KEEPALIVE:Lio/netty/channel/ChannelOption;

    .line 112
    invoke-virtual {p1, v0, v3}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->TCP_NODELAY:Lio/netty/channel/ChannelOption;

    .line 113
    invoke-virtual {p1, v0, v3}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    sget-object v0, Lio/netty/channel/ChannelOption;->CONNECT_TIMEOUT_MILLIS:Lio/netty/channel/ChannelOption;

    const/16 v1, 0x1388

    .line 114
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/netty/bootstrap/Bootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object p1

    check-cast p1, Lio/netty/bootstrap/Bootstrap;

    new-instance v0, Lcom/igrs/NettyClient$1;

    invoke-direct {v0, p0}, Lcom/igrs/NettyClient$1;-><init>(Lcom/igrs/NettyClient;)V

    .line 115
    invoke-virtual {p1, v0}, Lio/netty/bootstrap/Bootstrap;->handler(Lio/netty/channel/ChannelHandler;)Lio/netty/bootstrap/AbstractBootstrap;

    .line 123
    iput-boolean v2, p0, Lcom/igrs/NettyClient;->isExit:Z

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/NettyClient;)Lio/netty/channel/Channel;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    return-object p0
.end method

.method static synthetic access$002(Lcom/igrs/NettyClient;Lio/netty/channel/Channel;)Lio/netty/channel/Channel;
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    return-object p1
.end method

.method static synthetic access$100(Lcom/igrs/NettyClient;)I
    .locals 0

    .line 58
    iget p0, p0, Lcom/igrs/NettyClient;->index:I

    return p0
.end method

.method static synthetic access$108(Lcom/igrs/NettyClient;)I
    .locals 2

    .line 58
    iget v0, p0, Lcom/igrs/NettyClient;->index:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/NettyClient;->index:I

    return v0
.end method

.method static synthetic access$200(Lcom/igrs/NettyClient;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/igrs/NettyClient;->isExit:Z

    return p0
.end method

.method static synthetic access$302(Lcom/igrs/NettyClient;J)J
    .locals 0

    .line 58
    iput-wide p1, p0, Lcom/igrs/NettyClient;->lostTime:J

    return-wide p1
.end method

.method static synthetic access$402(Lcom/igrs/NettyClient;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/igrs/NettyClient;->my_dev_mac:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/igrs/NettyClient;)Lcom/igrs/tcp/TcpStateCallback;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/NettyClient;->callback:Lcom/igrs/tcp/TcpStateCallback;

    return-object p0
.end method

.method private exceptionHandler(Ljava/lang/Throwable;)V
    .locals 2

    .line 239
    instance-of v0, p1, Ljava/net/ConnectException;

    if-eqz v0, :cond_0

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient \u8fde\u63a5\u5f02\u5e38:{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 241
    :cond_0
    instance-of v0, p1, Ljava/nio/channels/ClosedChannelException;

    if-eqz v0, :cond_1

    const-string p1, "NettyClient connect error:{client has destroy}"

    .line 242
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 243
    :cond_1
    instance-of v0, p1, Ljava/util/concurrent/RejectedExecutionException;

    if-eqz v0, :cond_2

    const-string p1, "NettyClient connect error:RejectedExecutionException"

    .line 244
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p0}, Lcom/igrs/NettyClient;->onDestroy()V

    goto :goto_0

    .line 247
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient connect error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/igrs/NettyClient;
    .locals 2

    .line 88
    sget-object v0, Lcom/igrs/NettyClient;->instance:Lcom/igrs/NettyClient;

    if-nez v0, :cond_1

    .line 89
    const-class v0, Lcom/igrs/NettyClient;

    monitor-enter v0

    .line 90
    :try_start_0
    sget-object v1, Lcom/igrs/NettyClient;->instance:Lcom/igrs/NettyClient;

    if-nez v1, :cond_0

    .line 91
    new-instance v1, Lcom/igrs/NettyClient;

    invoke-direct {v1}, Lcom/igrs/NettyClient;-><init>()V

    sput-object v1, Lcom/igrs/NettyClient;->instance:Lcom/igrs/NettyClient;

    .line 93
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 95
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/NettyClient;->instance:Lcom/igrs/NettyClient;

    return-object v0
.end method

.method static synthetic lambda$sendSys$1([BLio/netty/util/concurrent/Future;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 375
    invoke-interface {p1}, Lio/netty/util/concurrent/Future;->isSuccess()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 376
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    const-string p0, "NettyClient sendSys ->send sys Success :"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    .line 378
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    const-string p0, "NettyClient sendSys ->send sys error:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private sendMsg(B[B)V
    .locals 6

    .line 393
    :try_start_0
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 397
    :cond_0
    array-length v0, p2

    const/4 v1, 0x5

    add-int/2addr v0, v1

    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 398
    aput-byte p1, v0, v2

    .line 399
    array-length v3, p2

    invoke-static {v3}, Lcom/igrs/util/Common;->intToByteArray(I)[B

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x4

    .line 400
    invoke-static {v3, v2, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 401
    array-length v3, p2

    invoke-static {p2, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 403
    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v1, v0}, Lio/netty/channel/Channel;->writeAndFlush(Ljava/lang/Object;)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    new-instance v1, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/NettyClient;B[B)V

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception p1

    const/4 p2, -0x1

    .line 429
    sput p2, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    .line 430
    iget-object p2, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz p2, :cond_2

    .line 431
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient send "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " e:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 433
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient send e:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method


# virtual methods
.method public closeNetty()V
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 287
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 288
    iput-object v1, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v0, :cond_1

    .line 291
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->flush()Lio/netty/channel/Channel;

    .line 292
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->disconnect()Lio/netty/channel/ChannelFuture;

    .line 293
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    .line 294
    iput-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 296
    :cond_1
    iget-object v0, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    if-eqz v0, :cond_2

    .line 297
    iget-object v0, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v0}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    .line 298
    iput-object v1, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    :cond_2
    return-void
.end method

.method public connectAsync()V
    .locals 3

    .line 132
    iget-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    if-eqz v0, :cond_0

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 134
    iget v0, p0, Lcom/igrs/NettyClient;->c_index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/NettyClient;->c_index:I

    .line 135
    iget-object v0, p0, Lcom/igrs/NettyClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    iget-object v1, p0, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    iget v2, p0, Lcom/igrs/NettyClient;->port:I

    invoke-virtual {v0, v1, v2}, Lio/netty/bootstrap/Bootstrap;->connect(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    .line 136
    iget-object v0, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    new-instance v1, Lcom/igrs/NettyClient$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/igrs/NettyClient$$ExternalSyntheticLambda3;-><init>(Lcom/igrs/NettyClient;)V

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    return-void
.end method

.method public getChannel()Lio/netty/channel/Channel;
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    return-object v0
.end method

.method public init(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    const-string v3, "NettyClient init started 5_3 !!! {"

    const-string v4, "NettyClient init  ---5_2 clientChannel:"

    const-string v5, "] timeout 10s"

    const-string v6, "NettyClient init started !!! {"

    const-string v7, "NettyClient \u8d85\u65f6init started !!! {"

    const-string v8, "NettyClient \u8d85\u65f6connect remote host["

    const-string v9, "NettyClient init  ---3 clientChannel:"

    const-string v10, "NettyClient init  \u8d85\u65f6---3 clientChannel:"

    .line 169
    iput-object v0, v1, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    .line 170
    iput v2, v1, Lcom/igrs/NettyClient;->port:I

    move-object/from16 v11, p3

    .line 171
    iput-object v11, v1, Lcom/igrs/NettyClient;->my_dev_id:Ljava/lang/String;

    move-object/from16 v11, p4

    .line 172
    iput-object v11, v1, Lcom/igrs/NettyClient;->my_dev_mac:Ljava/lang/String;

    move-object/from16 v11, p5

    .line 173
    iput-object v11, v1, Lcom/igrs/NettyClient;->my_dev_name:Ljava/lang/String;

    .line 174
    sput-object v0, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    .line 175
    invoke-static {}, Lcom/igrs/freelink/util/Rom;->isOppo()Z

    move-result v11

    const/4 v12, 0x0

    if-nez v11, :cond_0

    const-string v11, "OnePlus"

    sget-object v13, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 176
    :cond_0
    iput-boolean v12, v1, Lcom/igrs/NettyClient;->isReportHid:Z

    .line 178
    :cond_1
    iput v12, v1, Lcom/igrs/NettyClient;->c_index:I

    .line 180
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "NettyClient init 0 \u5c1d\u8bd5\u8fde\u63a5\u5230\u670d\u52a1\u7aef: "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ":"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 181
    iget-object v11, v1, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 183
    :try_start_0
    iget-object v11, v1, Lcom/igrs/NettyClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    invoke-virtual {v11, v0, v2}, Lio/netty/bootstrap/Bootstrap;->connect(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v11

    iput-object v11, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    const-string v11, "NettyClient init  ---1"

    .line 184
    invoke-static {v11}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 185
    iget-object v11, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    sget-object v13, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x3

    invoke-interface {v11, v14, v15, v13}, Lio/netty/channel/ChannelFuture;->awaitUninterruptibly(JLjava/util/concurrent/TimeUnit;)Z

    move-result v11

    const-string v13, "NettyClient init  ---2"

    .line 186
    invoke-static {v13}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v13, "} connect to server"

    const/4 v12, 0x1

    if-eqz v11, :cond_5

    .line 188
    :try_start_1
    iget-object v5, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v5}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object v5

    iput-object v5, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 189
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 190
    iget-object v5, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v5, :cond_2

    iget-object v5, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v5}, Lio/netty/channel/Channel;->isActive()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 192
    iget-object v0, v1, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v12

    :cond_2
    const-string v5, "NettyClient init  ---4"

    .line 195
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 196
    iget-object v5, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v5}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    move-result-object v5

    const-string v6, "NettyClient init  ---5"

    .line 197
    invoke-static {v6}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz v5, :cond_4

    const-string v5, "NettyClient init  ---5_1"

    .line 199
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 200
    iget-object v5, v1, Lcom/igrs/NettyClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    invoke-virtual {v5, v0, v2}, Lio/netty/bootstrap/Bootstrap;->connect(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    .line 201
    iget-object v0, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v14, v15, v2}, Lio/netty/channel/ChannelFuture;->awaitUninterruptibly(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 203
    iget-object v0, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v0}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 205
    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->isActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 207
    iget-object v0, v1, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v12

    .line 211
    :cond_3
    iget-object v0, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v0}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    move-result-object v0

    .line 212
    invoke-direct {v1, v0}, Lcom/igrs/NettyClient;->exceptionHandler(Ljava/lang/Throwable;)V

    :cond_4
    const-string v0, "NettyClient init  ---6"

    .line 214
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 216
    :cond_5
    iget-object v0, v1, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v0}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 218
    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->isActive()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 220
    iget-object v0, v1, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v12

    .line 223
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2}, Lio/netty/channel/Channel;->remoteAddress()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 226
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NettyClient connect e:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 228
    invoke-direct {v1, v0}, Lcom/igrs/NettyClient;->exceptionHandler(Ljava/lang/Throwable;)V

    .line 229
    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v0, :cond_7

    .line 230
    iget-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    const/4 v0, 0x0

    .line 231
    iput-object v0, v1, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    :cond_7
    :goto_0
    const-string v0, "NettyClient init  ---end"

    .line 234
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v2, 0x0

    return v2
.end method

.method public init(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/tcp/TcpStateCallback;)Z
    .locals 0

    .line 164
    iput-object p6, p0, Lcom/igrs/NettyClient;->callback:Lcom/igrs/tcp/TcpStateCallback;

    .line 165
    invoke-virtual/range {p0 .. p5}, Lcom/igrs/NettyClient;->init(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$connectAsync$0$com-igrs-NettyClient(Lio/netty/channel/ChannelFuture;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 137
    iget-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    if-eqz v0, :cond_0

    return-void

    .line 138
    :cond_0
    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 140
    invoke-direct {p0, p1}, Lcom/igrs/NettyClient;->exceptionHandler(Ljava/lang/Throwable;)V

    .line 141
    iget p1, p0, Lcom/igrs/NettyClient;->delay:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/igrs/NettyClient;->delay:I

    .line 142
    iget-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    if-nez v0, :cond_1

    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    .line 143
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/NettyClient;->reTime:J

    const-string p1, "NettyClient \u7b49\u5f852s \u540e\u91cd\u8fde"

    .line 144
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->eventLoop()Lio/netty/channel/EventLoop;

    move-result-object p1

    new-instance v0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/igrs/NettyClient$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/NettyClient;)V

    const-wide/16 v1, 0x2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, v2, v3}, Lio/netty/channel/EventLoop;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lio/netty/util/concurrent/ScheduledFuture;

    goto :goto_0

    .line 147
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient \u91cd\u8fde\u63a5\u5931\u8d25...  dif:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/NettyClient;->lostTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 148
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/TcpEvent;

    const/16 v1, 0x2762

    invoke-direct {v0, v1}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 149
    invoke-virtual {p0}, Lcom/igrs/NettyClient;->onDestroy()V

    goto :goto_0

    .line 152
    :cond_2
    iget-object p1, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 153
    iget-object p1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {p1}, Lio/netty/channel/Channel;->isActive()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient connectAsync started !!! {"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "} connect to server"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 155
    iget-object p1, p0, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$sendMsg$2$com-igrs-NettyClient(B[BLio/netty/util/concurrent/Future;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 404
    invoke-interface {p3}, Lio/netty/util/concurrent/Future;->isSuccess()Z

    move-result p3

    if-eqz p3, :cond_1

    const/16 p3, 0x33

    if-ne p1, p3, :cond_0

    .line 406
    iget p3, p0, Lcom/igrs/NettyClient;->video_count:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/igrs/NettyClient;->video_count:I

    .line 407
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/NettyClient;->video_time:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long p3, v0, v2

    if-ltz p3, :cond_0

    .line 408
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/NettyClient;->video_time:J

    .line 409
    iget p3, p0, Lcom/igrs/NettyClient;->video_count:I

    div-int/lit8 p3, p3, 0x3

    sput p3, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    .line 411
    iget-object p3, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {p3}, Lio/netty/channel/Channel;->isWritable()Z

    move-result p3

    .line 412
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->bytesBeforeUnwritable()J

    move-result-wide v0

    .line 413
    iget-object v2, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2}, Lio/netty/channel/Channel;->bytesBeforeWritable()J

    move-result-wide v2

    .line 415
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "NettyClient-->send video----"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/igrs/NettyClient;->index:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "------->count:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " isWritable:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v4, " "

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "fps"

    invoke-static {v0, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 416
    iput p3, p0, Lcom/igrs/NettyClient;->video_count:I

    :cond_0
    const/16 p3, 0x11

    if-ne p1, p3, :cond_2

    .line 420
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([B)V

    .line 421
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "cmd"

    .line 422
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    goto :goto_0

    .line 425
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "NettyClient sendMsg->FAILED type:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 256
    iget-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    if-nez v0, :cond_3

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient destroy--"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 258
    iput-boolean v0, p0, Lcom/igrs/NettyClient;->isExit:Z

    const/4 v0, 0x0

    .line 259
    sput v0, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    const/4 v0, 0x0

    .line 261
    :try_start_0
    iget-object v1, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v1, :cond_0

    .line 262
    invoke-interface {v1}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 263
    iput-object v0, p0, Lcom/igrs/NettyClient;->workerGroup:Lio/netty/channel/EventLoopGroup;

    .line 265
    :cond_0
    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    if-eqz v1, :cond_1

    .line 266
    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v1}, Lio/netty/channel/Channel;->flush()Lio/netty/channel/Channel;

    .line 267
    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v1}, Lio/netty/channel/Channel;->disconnect()Lio/netty/channel/ChannelFuture;

    .line 268
    iget-object v1, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v1}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    .line 269
    iput-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    .line 271
    :cond_1
    iget-object v1, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    if-eqz v1, :cond_2

    .line 272
    iget-object v1, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {v1}, Lio/netty/channel/ChannelFuture;->cause()Ljava/lang/Throwable;

    .line 273
    iput-object v0, p0, Lcom/igrs/NettyClient;->channelFuture:Lio/netty/channel/ChannelFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 276
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 278
    :cond_2
    :goto_0
    const-class v1, Lcom/igrs/NettyClient;

    monitor-enter v1

    .line 279
    :try_start_1
    sput-object v0, Lcom/igrs/NettyClient;->instance:Lcom/igrs/NettyClient;

    .line 280
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public sendAudioMessage([B)V
    .locals 1

    const/16 v0, 0x22

    .line 320
    invoke-direct {p0, v0, p1}, Lcom/igrs/NettyClient;->sendMsg(B[B)V

    return-void
.end method

.method public sendCMDMessage([B)V
    .locals 2

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient client->send_msg--->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " length:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/16 v0, 0x11

    .line 310
    invoke-direct {p0, v0, p1}, Lcom/igrs/NettyClient;->sendMsg(B[B)V

    return-void
.end method

.method public sendSYSMessage([B)V
    .locals 2

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient client->send_sys--->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " length:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/16 v0, 0x10

    .line 305
    invoke-direct {p0, v0, p1}, Lcom/igrs/NettyClient;->sendMsg(B[B)V

    return-void
.end method

.method public sendSys()V
    .locals 7

    .line 330
    iget-object v0, p0, Lcom/igrs/NettyClient;->my_dev_mac:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 331
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 332
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 333
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 334
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 335
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 336
    iget v0, v1, Landroid/graphics/Point;->y:I

    .line 337
    iget v0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    if-le v0, v2, :cond_0

    .line 338
    iget v0, v1, Landroid/graphics/Point;->y:I

    .line 339
    iget v1, v1, Landroid/graphics/Point;->x:I

    goto :goto_0

    .line 341
    :cond_0
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 342
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 347
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_brightness"

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 349
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    const/16 v2, 0x64

    .line 353
    :goto_1
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getAutoUnlock()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 354
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_1
    const-string v3, ""

    .line 356
    :goto_2
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v4

    invoke-virtual {v4}, Lcom/igrs/util/ConfigUtil;->getControlType()I

    move-result v4

    # hmod: эксперимент «Касания по Wi-Fi» подменяет способ управления (по умолчанию выключен)
    invoke-static {v4}, Lcom/igrs/fix/WifiTouch;->controlType(I)I

    move-result v4

    iput v4, p0, Lcom/igrs/NettyClient;->controlType:I

    .line 357
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "{\"cmd\":0,\"dev_id\":\""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/igrs/NettyClient;->my_dev_id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\",\"dev_mac\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/NettyClient;->my_dev_mac:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\",\"dev_name\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/NettyClient;->my_dev_name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\",\"password\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\",\"brightness\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"isReportHid\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/igrs/NettyClient;->isReportHid:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"controlType\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/igrs/NettyClient;->controlType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"width\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"height\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"retry\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 366
    iget v1, p0, Lcom/igrs/NettyClient;->c_index:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    move v1, v3

    goto :goto_3

    :cond_2
    move v1, v2

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"os\":0,\"version\":\"1.1.1201\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 367
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 368
    array-length v1, v0

    const/4 v4, 0x5

    add-int/2addr v1, v4

    new-array v1, v1, [B

    const/16 v5, 0x10

    .line 369
    aput-byte v5, v1, v3

    .line 370
    array-length v5, v0

    invoke-static {v5}, Lcom/igrs/util/Common;->intToByteArray(I)[B

    move-result-object v5

    const/4 v6, 0x4

    .line 371
    invoke-static {v5, v3, v1, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 372
    array-length v2, v0

    invoke-static {v0, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 374
    :try_start_1
    iget-object v2, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-interface {v2, v1}, Lio/netty/channel/Channel;->writeAndFlush(Ljava/lang/Object;)Lio/netty/channel/ChannelFuture;

    move-result-object v1

    new-instance v2, Lcom/igrs/NettyClient$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/igrs/NettyClient$$ExternalSyntheticLambda1;-><init>([B)V

    invoke-interface {v1, v2}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 382
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 383
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NettyClient sendSys ->send sys e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 385
    :goto_4
    iput v3, p0, Lcom/igrs/NettyClient;->delay:I

    goto :goto_5

    :cond_3
    const-string v0, "NettyClient sendSys ->send sys e= dev id is null"

    .line 387
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_5
    return-void
.end method

.method public sendVideoMessage([B)V
    .locals 1

    # AutoDoFix: не забиваем буфер Netty, пока канал не готов к записи
    iget-object v0, p0, Lcom/igrs/NettyClient;->clientChannel:Lio/netty/channel/Channel;

    invoke-static {v0}, Lcom/igrs/fix/VideoGate;->allow(Lio/netty/channel/Channel;)Z

    move-result v0

    if-nez v0, :autodofix_send

    return-void

    :autodofix_send
    const/16 v0, 0x33

    .line 315
    invoke-direct {p0, v0, p1}, Lcom/igrs/NettyClient;->sendMsg(B[B)V

    return-void
.end method
