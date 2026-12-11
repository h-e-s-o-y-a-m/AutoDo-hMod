.class Lcom/igrs/p2p/P2pServiceManager$13;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->connectP2P(Ljava/lang/String;)V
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

    .line 390
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$13;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 2

    .line 400
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$13;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "P2pServiceManager->connect->onFailure->BUSY"

    .line 410
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "P2pServiceManager->connect->onFailure->P2P_UNSUPPORTED"

    .line 403
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "P2pServiceManager->connect->onFailure->ERROR"

    .line 406
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager connect->onSuccess ser_p2p_mac:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$13;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z

    return-void
.end method
