.class Lcom/igrs/p2p/P2pServiceManager$11$1;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager$11;->onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/p2p/P2pServiceManager$11;

.field final synthetic val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pServiceManager$11;Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iput-object p2, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .locals 3

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager->onConnectionInfoAvailable->wifiP2pGroup \n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    new-instance v1, Lcom/igrs/p2p/P2pDevice;

    invoke-direct {v1}, Lcom/igrs/p2p/P2pDevice;-><init>()V

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->access$202(Lcom/igrs/p2p/P2pServiceManager;Lcom/igrs/p2p/P2pDevice;)Lcom/igrs/p2p/P2pDevice;

    .line 305
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pServiceManager;->access$200(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pDevice;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->val$wifiP2pInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 306
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 309
    :cond_0
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pServiceManager;->access$200(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pDevice;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    iput-object v1, v0, Lcom/igrs/p2p/P2pDevice;->name:Ljava/lang/String;

    .line 310
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pServiceManager;->access$200(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pDevice;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iput-object p1, v0, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    .line 311
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/P2pEvent;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager$11$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$11;

    iget-object v1, v1, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pServiceManager;->access$200(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pDevice;

    move-result-object v1

    const/16 v2, 0x2761

    invoke-direct {v0, v2, v1}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
