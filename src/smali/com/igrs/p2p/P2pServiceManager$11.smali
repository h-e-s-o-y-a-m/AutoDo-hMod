.class Lcom/igrs/p2p/P2pServiceManager$11;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/p2p/P2pServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/p2p/P2pServiceManager;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pServiceManager;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 3

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager->onConnectionInfoAvailable->Connected \n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 299
    iget-boolean v0, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    if-eqz v0, :cond_0

    .line 300
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager$11;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pServiceManager;->access$100(Lcom/igrs/p2p/P2pServiceManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v1

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$11$1;

    invoke-direct {v2, p0, p1}, Lcom/igrs/p2p/P2pServiceManager$11$1;-><init>(Lcom/igrs/p2p/P2pServiceManager$11;Landroid/net/wifi/p2p/WifiP2pInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V

    goto :goto_0

    .line 315
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager->onConnectionInfoAvailable->Connected as peer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
