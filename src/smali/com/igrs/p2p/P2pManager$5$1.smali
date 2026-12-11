.class Lcom/igrs/p2p/P2pManager$5$1;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager$5;->onFailure(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/p2p/P2pManager$5;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager$5;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$5$1;->this$1:Lcom/igrs/p2p/P2pManager$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStateAvailable(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 362
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$5$1;->this$1:Lcom/igrs/p2p/P2pManager$5;

    iget-object p1, p1, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$800(Lcom/igrs/p2p/P2pManager;)I

    move-result p1

    if-lez p1, :cond_0

    .line 363
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$5$1;->this$1:Lcom/igrs/p2p/P2pManager$5;

    iget-object p1, p1, Lcom/igrs/p2p/P2pManager$5;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->discover()V

    :cond_0
    return-void
.end method
