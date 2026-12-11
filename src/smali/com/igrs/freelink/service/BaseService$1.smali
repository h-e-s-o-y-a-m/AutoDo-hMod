.class Lcom/igrs/freelink/service/BaseService$1;
.super Ljava/lang/Thread;
.source "BaseService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/service/BaseService;->onP2pEventBus(Lcom/igrs/event/P2pEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/BaseService;

.field final synthetic val$device:Lcom/igrs/freelink/entity/Device;

.field final synthetic val$event:Lcom/igrs/event/P2pEvent;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/BaseService;Lcom/igrs/freelink/entity/Device;Lcom/igrs/event/P2pEvent;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/igrs/freelink/service/BaseService$1;->this$0:Lcom/igrs/freelink/service/BaseService;

    iput-object p2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iput-object p3, p0, Lcom/igrs/freelink/service/BaseService$1;->val$event:Lcom/igrs/event/P2pEvent;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 245
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x0

    .line 248
    :goto_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v2, v2, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/igrs/freelink/entity/Device;

    if-eqz v1, :cond_0

    .line 250
    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget v1, v1, Lcom/igrs/freelink/entity/Device;->port:I

    iput v1, v2, Lcom/igrs/freelink/entity/Device;->port:I

    .line 255
    :cond_0
    iget-object v1, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v1, v1, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    .line 256
    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$event:Lcom/igrs/event/P2pEvent;

    iget-object v2, v2, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    invoke-static {v2}, Lcom/igrs/common/NetManager;->ping(Ljava/lang/String;)Z

    move-result v2

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BaseService->onP2pEventBus->connectTcp->run dev_id:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v4, v4, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",ip="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/freelink/service/BaseService$1;->val$event:Lcom/igrs/event/P2pEvent;

    iget-object v4, v4, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v4, v4, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",ser_port="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget v4, v4, Lcom/igrs/freelink/entity/Device;->port:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",isIpEnable:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 258
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v3

    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$event:Lcom/igrs/event/P2pEvent;

    iget-object v2, v2, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v4, v2, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget v5, v2, Lcom/igrs/freelink/entity/Device;->port:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "-"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v6

    invoke-virtual {v6}, Lcom/igrs/util/ConfigUtil;->getIdentification()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/util/ConfigUtil;->getBtDevMac()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/util/ConfigUtil;->getBtName()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/igrs/freelink/service/BaseService$1$1;

    invoke-direct {v9, p0, v1}, Lcom/igrs/freelink/service/BaseService$1$1;-><init>(Lcom/igrs/freelink/service/BaseService$1;Ljava/lang/String;)V

    invoke-virtual/range {v3 .. v9}, Lcom/igrs/NettyClient;->init(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/tcp/TcpStateCallback;)Z

    move-result v2

    .line 265
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BaseService->onP2pEventBus->connectTcp->result:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",count="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    if-le v0, v2, :cond_2

    .line 270
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 271
    new-instance v0, Lcom/igrs/event/TcpEvent;

    const-string v2, ""

    const-string v3, "dev_name"

    const/16 v4, 0x2763

    invoke-direct {v0, v4, v2, v1, v3}, Lcom/igrs/event/TcpEvent;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :goto_1
    return-void

    :cond_2
    add-int/lit8 v0, v0, 0x1

    const-wide/16 v1, 0x3e8

    .line 277
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v1

    .line 279
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0
.end method
