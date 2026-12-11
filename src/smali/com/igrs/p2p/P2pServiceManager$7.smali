.class Lcom/igrs/p2p/P2pServiceManager$7;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V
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

    .line 233
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$7;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 236
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$7;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    iget-object v0, v0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager$7;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pServiceManager;->access$100(Lcom/igrs/p2p/P2pServiceManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v1

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$7$1;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$7$1;-><init>(Lcom/igrs/p2p/P2pServiceManager$7;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method
