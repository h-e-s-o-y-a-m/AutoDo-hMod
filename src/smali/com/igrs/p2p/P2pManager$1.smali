.class Lcom/igrs/p2p/P2pManager$1;
.super Landroid/content/BroadcastReceiver;
.source "P2pManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/p2p/P2pManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/p2p/P2pManager;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 54
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->Wifi Direct action:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",waitFindMe="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v0, "android.net.wifi.p2p.PEERS_CHANGED"

    .line 56
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 58
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p2}, Lcom/igrs/p2p/P2pManager;->access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p2

    new-instance v0, Lcom/igrs/p2p/P2pManager$1$1;

    invoke-direct {v0, p0}, Lcom/igrs/p2p/P2pManager$1$1;-><init>(Lcom/igrs/p2p/P2pManager$1;)V

    invoke-virtual {p1, p2, v0}, Landroid/net/wifi/p2p/WifiP2pManager;->requestPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;)V

    goto/16 :goto_1

    :cond_0
    const-string v0, "android.net.wifi.p2p.DISCOVERY_STATE_CHANGE"

    .line 95
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    const-string p1, "discoveryState"

    .line 96
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_1

    const-string p2, "\u505c\u6b62\u626b\u63cf"

    goto :goto_0

    :cond_1
    const-string p2, "\u5f00\u59cb\u626b\u63cf"

    :goto_0
    if-ne p1, v1, :cond_2

    .line 98
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$700(Lcom/igrs/p2p/P2pManager;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 99
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    # AutoDoFix: перезапуск поиска с нарастающей паузой и пределом
    invoke-static {p1}, Lcom/igrs/fix/P2pFix;->rediscover(Lcom/igrs/p2p/P2pManager;)V

    :cond_2
    const-string p1, "P2pManager->WIFI_P2P_DISCOVERY_CHANGED_ACTION->state:"

    .line 101
    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v0, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    .line 102
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 104
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    if-nez p1, :cond_4

    return-void

    :cond_4
    const-string p1, "networkInfo"

    .line 107
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 108
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "P2pManager->WIFI_P2P_CONNECTION_CHANGED_ACTION->isConnected:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\nnetworkInfo="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 109
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p2}, Lcom/igrs/p2p/P2pManager;->access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$1;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1, p2, v0}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    goto :goto_1

    :cond_5
    const-string v0, "android.net.wifi.p2p.STATE_CHANGED"

    .line 110
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "wifi_p2p_state"

    .line 111
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 112
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "P2pManager->WIFI_P2P_STATE_CHANGED_ACTION wifiState="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method
