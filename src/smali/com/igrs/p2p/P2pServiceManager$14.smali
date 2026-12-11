.class Lcom/igrs/p2p/P2pServiceManager$14;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->disconnect()V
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

    .line 419
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$14;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 2

    .line 429
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$14;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager->disconnect->cancelConnect->onFailure->reason:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 2

    const-string v0, "P2pServiceManager->disconnect->cancelConnect->onSuccess"

    .line 422
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 423
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$14;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z

    .line 424
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$14;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V

    return-void
.end method
