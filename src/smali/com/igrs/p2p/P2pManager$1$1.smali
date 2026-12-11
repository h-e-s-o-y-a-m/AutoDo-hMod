.class Lcom/igrs/p2p/P2pManager$1$1;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager$1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/p2p/P2pManager$1;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager$1;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPeersAvailable(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .locals 6

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->onPeersAvailable----------------->>>>>>> \n waitFindMe:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    .line 62
    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \n size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 63
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \n ser_p2p_mac:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v0, v0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$300(Lcom/igrs/p2p/P2pManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 67
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v0, v0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$300(Lcom/igrs/p2p/P2pManager;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    move v0, p1

    .line 68
    :goto_0
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$300(Lcom/igrs/p2p/P2pManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 69
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v1, v1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$400(Lcom/igrs/p2p/P2pManager;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 70
    :try_start_0
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v2}, Lcom/igrs/p2p/P2pManager;->access$500(Lcom/igrs/p2p/P2pManager;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/util/NetWorkUtil;->getFrequency(Landroid/content/Context;)V

    .line 71
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v2}, Lcom/igrs/p2p/P2pManager;->access$300(Lcom/igrs/p2p/P2pManager;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "P2pManager->\u5df2\u627e\u5230\u8bbe\u5907 PeerListListener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " state:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    .line 73
    invoke-static {v4}, Lcom/igrs/util/NetWorkUtil;->getP2pDeviceStateString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " name:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " address:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ser_p2p_mac:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 72
    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 78
    iget-object v3, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v3, v3, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v3}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v3, v3, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    sget-object v4, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    iget-object v5, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/igrs/p2p/P2pManager;->checkCurrentP2p(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 79
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "P2pManager->PeerListListener  find me  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "->name:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " address:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ser_p2p_mac:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v0, v0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0, v2}, Lcom/igrs/p2p/P2pManager;->access$602(Lcom/igrs/p2p/P2pManager;Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 81
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v0, v0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0, p1}, Lcom/igrs/p2p/P2pManager;->access$002(Lcom/igrs/p2p/P2pManager;Z)Z

    .line 82
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object p1, p1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$400(Lcom/igrs/p2p/P2pManager;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 83
    iget p1, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    if-nez p1, :cond_0

    .line 84
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object p1, p1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v0, v0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object v2, v2, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    goto :goto_1

    .line 86
    :cond_0
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1$1;->this$1:Lcom/igrs/p2p/P2pManager$1;

    iget-object p1, p1, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v0, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/igrs/p2p/P2pManager;->connect(Ljava/lang/String;)V

    .line 88
    :goto_1
    monitor-exit v1

    goto :goto_2

    .line 90
    :cond_1
    monitor-exit v1

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_2
    return-void
.end method
