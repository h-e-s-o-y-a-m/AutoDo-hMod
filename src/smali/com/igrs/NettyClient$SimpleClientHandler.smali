.class public Lcom/igrs/NettyClient$SimpleClientHandler;
.super Lio/netty/channel/ChannelInboundHandlerAdapter;
.source "NettyClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/NettyClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SimpleClientHandler"
.end annotation


# instance fields
.field private compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

.field private head_index:I

.field private lastSendTime:J

.field private lock_readdata:Ljava/lang/Object;

.field final synthetic this$0:Lcom/igrs/NettyClient;


# direct methods
.method public constructor <init>(Lcom/igrs/NettyClient;)V
    .locals 1

    .line 446
    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-direct {p0}, Lio/netty/channel/ChannelInboundHandlerAdapter;-><init>()V

    .line 442
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->lock_readdata:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 444
    iput p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->head_index:I

    .line 447
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient SimpleClientHandler------\u6784\u9020-----"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 448
    invoke-static {}, Lio/netty/buffer/Unpooled;->compositeBuffer()Lio/netty/buffer/CompositeByteBuf;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    return-void
.end method

.method private reconnectionAsync(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 4

    .line 557
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$200(Lcom/igrs/NettyClient;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 558
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/igrs/NettyClient;->access$302(Lcom/igrs/NettyClient;J)J

    .line 559
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->eventLoop()Lio/netty/channel/EventLoop;

    move-result-object p1

    new-instance v0, Lcom/igrs/NettyClient$SimpleClientHandler$2;

    invoke-direct {v0, p0}, Lcom/igrs/NettyClient$SimpleClientHandler$2;-><init>(Lcom/igrs/NettyClient$SimpleClientHandler;)V

    const-wide/16 v1, 0x1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, v2, v3}, Lio/netty/channel/EventLoop;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lio/netty/util/concurrent/ScheduledFuture;

    goto :goto_0

    :cond_0
    const-string p1, "NettyClient reconnectionAsync but exit....."

    .line 571
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private rev_data(B[B)V
    .locals 8

    const-string v0, "00:00:00:00:00:00"

    const-string v1, "cmd_0_dataStr="

    const-string v2, "NettyClient rev_msg->typ:"

    const/16 v3, 0x33

    const-string v4, "GBK"

    if-eq p1, v3, :cond_0

    const/16 v3, 0x44

    if-eq p1, v3, :cond_0

    :try_start_0
    const-string v3, "igrs_tcp"

    .line 655
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " GBK  data  size="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v5, p2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, p2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/16 v2, 0x10

    if-ne p1, v2, :cond_6

    .line 678
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "cmd"

    .line 679
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_7

    .line 681
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 682
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 683
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/igrs/event/Cmd_0;

    invoke-virtual {p2, v2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    move-object v6, p2

    check-cast v6, Lcom/igrs/event/Cmd_0;

    if-eqz v6, :cond_7

    .line 685
    iget p2, v6, Lcom/igrs/event/Cmd_0;->versionCode:I

    invoke-static {p2}, Lcom/igrs/util/Common;->setVersionCode(I)V

    .line 686
    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v1, v6, Lcom/igrs/event/Cmd_0;->dev_mac:Ljava/lang/String;

    iput-object v1, p2, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    .line 687
    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v1, v6, Lcom/igrs/event/Cmd_0;->dev_mac:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/igrs/NettyClient;->access$402(Lcom/igrs/NettyClient;Ljava/lang/String;)Ljava/lang/String;

    const-string p2, ""
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    .line 690
    :try_start_2
    iget-object p2, v6, Lcom/igrs/event/Cmd_0;->dev_name:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-object v5, p2

    .line 693
    :try_start_3
    iget-object p2, v6, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 694
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p2

    iget-object v1, v6, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/igrs/util/ConfigUtil;->setCarModel(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    :cond_1
    const/4 p2, 0x0

    .line 698
    :try_start_4
    iget v1, v6, Lcom/igrs/event/Cmd_0;->state:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_0

    :catch_2
    move v1, p2

    .line 701
    :goto_0
    :try_start_5
    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v2}, Lcom/igrs/NettyClient;->access$500(Lcom/igrs/NettyClient;)Lcom/igrs/tcp/TcpStateCallback;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 702
    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v2}, Lcom/igrs/NettyClient;->access$500(Lcom/igrs/NettyClient;)Lcom/igrs/tcp/TcpStateCallback;

    move-result-object v2

    iget-object v4, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v4, v4, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    if-ne v1, v3, :cond_2

    move p2, v3

    :cond_2
    iget v7, v6, Lcom/igrs/event/Cmd_0;->activeState:I

    invoke-interface {v2, v4, v5, p2, v7}, Lcom/igrs/tcp/TcpStateCallback;->stateChange(Ljava/lang/String;Ljava/lang/String;ZI)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    :cond_3
    if-ne v1, v3, :cond_5

    :try_start_6
    const-string p2, "client_mac"

    .line 707
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 708
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 709
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/igrs/util/ConfigUtil;->setBtDevMac(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 713
    :catch_3
    :cond_4
    :try_start_7
    new-instance p1, Lcom/igrs/event/TcpEvent;

    const/16 v2, 0x2761

    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v3, p2, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v4, p2, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/igrs/event/TcpEvent;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/event/Cmd_0;)V

    goto :goto_1

    .line 715
    :cond_5
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {p1, v0}, Lcom/igrs/NettyClient;->access$402(Lcom/igrs/NettyClient;Ljava/lang/String;)Ljava/lang/String;

    .line 716
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setBtDevMac(Ljava/lang/String;)V

    .line 717
    new-instance p1, Lcom/igrs/event/TcpEvent;

    const/16 v2, 0x2764

    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v3, p2, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v4, p2, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/igrs/event/TcpEvent;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/event/Cmd_0;)V

    .line 719
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_2

    :catch_4
    move-exception p1

    .line 723
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 724
    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {p2}, Lio/netty/buffer/CompositeByteBuf;->clear()Lio/netty/buffer/CompositeByteBuf;

    .line 725
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient TYPY_SYS rev_cmd->e:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    const/16 v0, 0x11

    if-ne p1, v0, :cond_7

    .line 728
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v0, v0, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 729
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/event/CmdEvent;

    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v2, v2, Lcom/igrs/NettyClient;->dev_mac:Ljava/lang/String;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p2}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v1, p1, v2, v3}, Lcom/igrs/event/CmdEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :cond_7
    :goto_2
    return-void
.end method


# virtual methods
.method public analysisByteBuffer(Lio/netty/buffer/ByteBuf;)V
    .locals 5

    .line 608
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->lock_readdata:Ljava/lang/Object;

    monitor-enter v0

    .line 609
    :try_start_0
    iget-object v1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p1}, Lio/netty/buffer/CompositeByteBuf;->addComponent(ZLio/netty/buffer/ByteBuf;)Lio/netty/buffer/CompositeByteBuf;

    .line 610
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {p1}, Lcom/igrs/NettyClient;->access$200(Lcom/igrs/NettyClient;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result p1

    const/4 v1, 0x5

    if-le p1, v1, :cond_6

    .line 611
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lio/netty/buffer/CompositeByteBuf;->readerIndex(I)Lio/netty/buffer/CompositeByteBuf;

    .line 612
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {p1, v1}, Lio/netty/buffer/CompositeByteBuf;->getByte(I)B

    move-result p1

    .line 613
    iget-object v1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v1, v2}, Lio/netty/buffer/CompositeByteBuf;->readerIndex(I)Lio/netty/buffer/CompositeByteBuf;

    const/4 v1, 0x4

    new-array v1, v1, [B

    .line 616
    iget-object v3, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v3, v1}, Lio/netty/buffer/CompositeByteBuf;->readBytes([B)Lio/netty/buffer/CompositeByteBuf;

    .line 618
    invoke-static {v1}, Lcom/igrs/util/Common;->byteArrayToInt([B)I

    move-result v1

    if-ltz v1, :cond_5

    const v3, 0x764fe9

    if-le v1, v3, :cond_1

    goto/16 :goto_3

    .line 625
    :cond_1
    iget-object v3, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v3}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result v3

    if-le v1, v3, :cond_2

    goto/16 :goto_4

    .line 631
    :cond_2
    new-array v1, v1, [B

    .line 632
    iget-object v3, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v3, v1}, Lio/netty/buffer/CompositeByteBuf;->readBytes([B)Lio/netty/buffer/CompositeByteBuf;

    .line 633
    iget-object v3, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v3}, Lio/netty/buffer/CompositeByteBuf;->discardReadBytes()Lio/netty/buffer/CompositeByteBuf;

    const/16 v3, 0x10

    if-eq p1, v3, :cond_4

    const/16 v3, 0x11

    if-eq p1, v3, :cond_4

    const/16 v3, 0x33

    if-eq p1, v3, :cond_4

    const/16 v3, 0x22

    if-eq p1, v3, :cond_4

    const/16 v3, 0x44

    if-ne p1, v3, :cond_3

    goto/16 :goto_2

    :cond_3
    if-nez p1, :cond_0

    .line 637
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/igrs/util/RuntimeInfo;->heartbeat:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string p1, "igrs_tcp"

    .line 639
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NettyClient rev---"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v4, v4, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "----\u5fc3\u8df3---"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v4}, Lcom/igrs/NettyClient;->access$100(Lcom/igrs/NettyClient;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "----->readbytes:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/igrs/util/Common;->byteArrayToInt([B)I

    move-result v4

    invoke-static {v4}, Lcom/igrs/util/Common;->toLittleEndian(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " hashCode:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    :try_start_2
    const-string p1, "igrs_tcp"

    .line 641
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NettyClient rev---"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v4, v4, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "----\u5fc3\u8df3---"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v4}, Lcom/igrs/NettyClient;->access$100(Lcom/igrs/NettyClient;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "----->readbytes:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " hashCode:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/igrs/util/RuntimeInfo;->heartbeat:J

    goto/16 :goto_0

    .line 635
    :cond_4
    :goto_2
    invoke-direct {p0, p1, v1}, Lcom/igrs/NettyClient$SimpleClientHandler;->rev_data(B[B)V

    goto/16 :goto_0

    .line 621
    :cond_5
    :goto_3
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-virtual {p1}, Lcom/igrs/NettyClient;->onDestroy()V

    const-string p1, "igrs_tcp"

    .line 622
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NettyClient------\u9519\u8bef \u6570\u636e\u957f\u5ea6 blocksize:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " readableBytes:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->compositeByteBuf:Lio/netty/buffer/CompositeByteBuf;

    invoke-virtual {v2}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    :cond_6
    :goto_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public channelActive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/NettyClient;->access$002(Lcom/igrs/NettyClient;Lio/netty/channel/Channel;)Lio/netty/channel/Channel;

    .line 484
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$108(Lcom/igrs/NettyClient;)I

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient channelActive \u8fde\u63a5\u6210\u529f index:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v1}, Lcom/igrs/NettyClient;->access$100(Lcom/igrs/NettyClient;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " local:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 487
    :try_start_0
    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v0, v0, Lcom/igrs/NettyClient;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 488
    :goto_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v0

    invoke-interface {v0}, Lio/netty/channel/Channel;->isWritable()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {v0}, Lcom/igrs/NettyClient;->access$200(Lcom/igrs/NettyClient;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 491
    :cond_0
    iget-object p1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-virtual {p1}, Lcom/igrs/NettyClient;->sendSys()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 493
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public channelInactive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 518
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient channelInactive:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 519
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v0

    invoke-interface {v0, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 520
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v0

    invoke-interface {v0}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    .line 521
    invoke-direct {p0, p1}, Lcom/igrs/NettyClient$SimpleClientHandler;->reconnectionAsync(Lio/netty/channel/ChannelHandlerContext;)V

    return-void
.end method

.method public channelRead(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 455
    :try_start_0
    check-cast p2, Lio/netty/buffer/ByteBuf;

    .line 456
    invoke-virtual {p0, p2}, Lcom/igrs/NettyClient$SimpleClientHandler;->analysisByteBuffer(Lio/netty/buffer/ByteBuf;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 475
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 476
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient channelRead----e:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public channelUnregistered(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient channelUnregistered:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 502
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->eventLoop()Lio/netty/channel/EventLoop;

    move-result-object p1

    .line 503
    new-instance v0, Lcom/igrs/NettyClient$SimpleClientHandler$1;

    invoke-direct {v0, p0}, Lcom/igrs/NettyClient$SimpleClientHandler$1;-><init>(Lcom/igrs/NettyClient$SimpleClientHandler;)V

    const-wide/16 v1, 0x3e8

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, v2, v3}, Lio/netty/channel/EventLoop;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lio/netty/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public exceptionCaught(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 526
    instance-of v0, p2, Ljava/io/IOException;

    const-string v1, "NettyClient exceptionCaught:\u5ba2\u6237\u7aef["

    if-eqz v0, :cond_0

    .line 527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]\u548c\u8fdc\u7a0b\u65ad\u5f00\u8fde\u63a5 cause:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 529
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] cause:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 531
    :goto_0
    iget-object p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    invoke-static {p2}, Lcom/igrs/NettyClient;->access$200(Lcom/igrs/NettyClient;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 532
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p2

    invoke-interface {p2, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 533
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->close()Lio/netty/channel/ChannelFuture;

    .line 534
    invoke-direct {p0, p1}, Lcom/igrs/NettyClient$SimpleClientHandler;->reconnectionAsync(Lio/netty/channel/ChannelHandlerContext;)V

    :cond_1
    return-void
.end method

.method public handlerAdded(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 543
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient handlerAdded\uff1a  hashCode:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public handlerRemoved(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 549
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NettyClient \u8fde\u63a5\u65ad\u5f00 handlerRemoved   hashCode:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$userEventTriggered$0$com-igrs-NettyClient$SimpleClientHandler(Ljava/lang/Object;Lio/netty/channel/ChannelHandlerContext;Lio/netty/util/concurrent/Future;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 591
    invoke-interface {p3}, Lio/netty/util/concurrent/Future;->isSuccess()Z

    move-result p3

    const-string v0, " "

    const-string v1, " evt:"

    if-eqz p3, :cond_0

    .line 592
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->lastSendTime:J

    .line 593
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "NettyClient \u53d1\u9001\u5fc3\u8df3\u6210\u529f  Override ip:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object p3, p3, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " write->Success"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 595
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "NettyClient \u53d1\u9001\u5fc3\u8df3\u8d85\u65f6  Override ip:"

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v2, v2, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " write->FAILED dif:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->lastSendTime:J

    sub-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 596
    invoke-interface {p2}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    :goto_0
    return-void
.end method

.method public userEventTriggered(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 579
    instance-of v0, p2, Lio/netty/handler/timeout/IdleStateEvent;

    if-eqz v0, :cond_1

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NettyClient Override ip:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->this$0:Lcom/igrs/NettyClient;

    iget-object v1, v1, Lcom/igrs/NettyClient;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " evt:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 581
    move-object v0, p2

    check-cast v0, Lio/netty/handler/timeout/IdleStateEvent;

    invoke-virtual {v0}, Lio/netty/handler/timeout/IdleStateEvent;->state()Lio/netty/handler/timeout/IdleState;

    move-result-object v1

    sget-object v2, Lio/netty/handler/timeout/IdleState;->WRITER_IDLE:Lio/netty/handler/timeout/IdleState;

    if-ne v1, v2, :cond_0

    .line 582
    iget v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->head_index:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->head_index:I

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/igrs/NettyClient$SimpleClientHandler;->head_index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 584
    array-length v2, v0

    const/4 v3, 0x5

    add-int/2addr v2, v3

    new-array v2, v2, [B

    const/4 v4, 0x0

    .line 585
    aput-byte v4, v2, v4

    .line 586
    array-length v5, v0

    invoke-static {v5}, Lcom/igrs/util/Common;->intToByteArray(I)[B

    move-result-object v5

    const/4 v6, 0x4

    .line 587
    invoke-static {v5, v4, v2, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 588
    array-length v1, v0

    invoke-static {v0, v4, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 590
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v0

    invoke-interface {v0, v2}, Lio/netty/channel/Channel;->writeAndFlush(Ljava/lang/Object;)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    new-instance v1, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/igrs/NettyClient$SimpleClientHandler$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/NettyClient$SimpleClientHandler;Ljava/lang/Object;Lio/netty/channel/ChannelHandlerContext;)V

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    goto :goto_0

    .line 599
    :cond_0
    invoke-virtual {v0}, Lio/netty/handler/timeout/IdleStateEvent;->state()Lio/netty/handler/timeout/IdleState;

    move-result-object p2

    sget-object v0, Lio/netty/handler/timeout/IdleState;->READER_IDLE:Lio/netty/handler/timeout/IdleState;

    if-ne p2, v0, :cond_2

    .line 600
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    goto :goto_0

    .line 603
    :cond_1
    invoke-super {p0, p1, p2}, Lio/netty/channel/ChannelInboundHandlerAdapter;->userEventTriggered(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method
