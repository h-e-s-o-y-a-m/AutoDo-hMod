.class Lcom/igrs/p2p/P2pManager$9;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->checkP2pState()V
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

    .line 440
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager checkP2pState->onConnectionInfoAvailable:->wifiP2pGroup->SDK:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 445
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->isGroupOwner()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 446
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    goto :goto_0

    .line 448
    :cond_0
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    goto :goto_0

    .line 451
    :cond_1
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$9;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    :goto_0
    return-void
.end method
