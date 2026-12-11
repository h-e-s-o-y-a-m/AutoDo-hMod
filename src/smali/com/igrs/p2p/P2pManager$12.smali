.class Lcom/igrs/p2p/P2pManager$12;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/p2p/P2pManager;

.field final synthetic val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager;Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iput-object p2, p0, Lcom/igrs/p2p/P2pManager$12;->val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .locals 3

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->onConnectionInfoAvailable:->wifiP2pGroup->SDK:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n wifiP2pGroup:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n ser_p2p_mac:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 499
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->isGroupOwner()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 500
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 501
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    sget-object v0, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/igrs/p2p/P2pManager;->connect(Ljava/lang/String;)V

    return-void

    .line 508
    :cond_0
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    new-instance v2, Lcom/igrs/p2p/P2pDevice;

    invoke-direct {v2}, Lcom/igrs/p2p/P2pDevice;-><init>()V

    iput-object v2, v1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    .line 509
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$12;->val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    .line 510
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    iput-object v2, v1, Lcom/igrs/p2p/P2pDevice;->name:Ljava/lang/String;

    .line 511
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iput-object v2, v1, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    .line 512
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2pManager->onConnectionInfoAvailable ip:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " name:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mac:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ser_p2p_mac:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 513
    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 514
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2pManager->onConnectionInfoAvailable:->p2p_mac:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " RuntimeInfo ser_p2p_mac:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 516
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lcom/igrs/p2p/P2pManager;->checkCurrentP2p(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 517
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iput-object v0, p1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    .line 518
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 519
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    sget-object v0, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/igrs/p2p/P2pManager;->connect(Ljava/lang/String;)V

    goto :goto_0

    .line 521
    :cond_1
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/igrs/p2p/P2pManager;->access$702(Lcom/igrs/p2p/P2pManager;Z)Z

    .line 522
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/p2p/P2pManager;->access$802(Lcom/igrs/p2p/P2pManager;I)I

    .line 523
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/P2pEvent;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    const/16 v2, 0x2761

    invoke-direct {v0, v2, v1}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto :goto_0

    .line 527
    :cond_2
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$12;->this$0:Lcom/igrs/p2p/P2pManager;

    iput-object v0, p1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    :cond_3
    :goto_0
    return-void
.end method
