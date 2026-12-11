.class Lcom/igrs/freelink/service/BaseService$2;
.super Ljava/lang/Thread;
.source "BaseService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/service/BaseService;->onApEventBus(Lcom/igrs/event/ApEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/BaseService;

.field final synthetic val$event:Lcom/igrs/event/ApEvent;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/BaseService;Lcom/igrs/event/ApEvent;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/igrs/freelink/service/BaseService$2;->this$0:Lcom/igrs/freelink/service/BaseService;

    iput-object p2, p0, Lcom/igrs/freelink/service/BaseService$2;->val$event:Lcom/igrs/event/ApEvent;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 313
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 314
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 318
    :cond_0
    iget-object v1, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    const/4 v2, 0x0

    .line 321
    :goto_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v3

    iget-object v3, v3, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v4, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/igrs/freelink/entity/Device;

    if-eqz v3, :cond_1

    .line 323
    iget v3, v3, Lcom/igrs/freelink/entity/Device;->port:I

    iput v3, v0, Lcom/igrs/freelink/entity/Device;->port:I

    .line 325
    :cond_1
    iget-object v3, p0, Lcom/igrs/freelink/service/BaseService$2;->val$event:Lcom/igrs/event/ApEvent;

    iget-object v3, v3, Lcom/igrs/event/ApEvent;->ip:Ljava/lang/String;

    invoke-static {v3}, Lcom/igrs/common/NetManager;->ping(Ljava/lang/String;)Z

    move-result v3

    .line 326
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "BaseService->onApEventBus->connectTcp->run dev_id:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",ApIp="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/freelink/service/BaseService$2;->val$event:Lcom/igrs/event/ApEvent;

    iget-object v5, v5, Lcom/igrs/event/ApEvent;->ip:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",isIpEnable:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 327
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v4

    iget-object v3, p0, Lcom/igrs/freelink/service/BaseService$2;->val$event:Lcom/igrs/event/ApEvent;

    iget-object v5, v3, Lcom/igrs/event/ApEvent;->ip:Ljava/lang/String;

    iget v6, v0, Lcom/igrs/freelink/entity/Device;->port:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "-"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v7

    invoke-virtual {v7}, Lcom/igrs/util/ConfigUtil;->getIdentification()I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getBtDevMac()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getBtName()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/igrs/freelink/service/BaseService$2$1;

    invoke-direct {v10, p0, v1}, Lcom/igrs/freelink/service/BaseService$2$1;-><init>(Lcom/igrs/freelink/service/BaseService$2;Ljava/lang/String;)V

    invoke-virtual/range {v4 .. v10}, Lcom/igrs/NettyClient;->init(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/tcp/TcpStateCallback;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x2

    if-le v2, v3, :cond_3

    .line 338
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 339
    new-instance v0, Lcom/igrs/event/TcpEvent;

    const-string v2, ""

    const-string v3, "dev_name"

    const/16 v4, 0x2763

    invoke-direct {v0, v4, v2, v1, v3}, Lcom/igrs/event/TcpEvent;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :goto_1
    return-void

    :cond_3
    add-int/lit8 v2, v2, 0x1

    const-wide/16 v3, 0x3e8

    .line 345
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v3

    .line 347
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0
.end method
