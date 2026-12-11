.class Lcom/igrs/p2p/P2pManager$5;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V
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

    .line 344
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 2

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->stopPeerDiscovery->onFailure->reason:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 356
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_0

    .line 357
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    new-instance v1, Lcom/igrs/p2p/P2pManager$5$1;

    invoke-direct {v1, p0}, Lcom/igrs/p2p/P2pManager$5$1;-><init>(Lcom/igrs/p2p/P2pManager$5;)V

    invoke-virtual {p1, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->requestDiscoveryState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;)V

    goto :goto_0

    .line 369
    :cond_0
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$800(Lcom/igrs/p2p/P2pManager;)I

    move-result p1

    if-lez p1, :cond_1

    .line 370
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->discover()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "P2pManager->stopPeerDiscovery->onSuccess"

    .line 347
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 348
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$800(Lcom/igrs/p2p/P2pManager;)I

    move-result v0

    if-lez v0, :cond_0

    .line 349
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pManager;->discover()V

    :cond_0
    return-void
.end method
