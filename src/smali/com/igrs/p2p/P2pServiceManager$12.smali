.class Lcom/igrs/p2p/P2pServiceManager$12;
.super Landroid/content/BroadcastReceiver;
.source "P2pServiceManager.java"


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

    .line 321
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$12;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 325
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pServiceManager->->onReceive->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    const-string v0, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    .line 327
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 328
    iget-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$12;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    iget-object p1, p1, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "networkInfo"

    .line 331
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 332
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "P2pServiceManager->->onReceive->isConnected:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 333
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "P2pServiceManager->->Connected to p2p network. Requesting network details"

    .line 334
    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 335
    iget-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$12;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/igrs/p2p/P2pServiceManager;->access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z

    goto :goto_0

    :cond_1
    const-string v0, "android.net.wifi.p2p.THIS_DEVICE_CHANGED"

    .line 341
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "wifiP2pDevice"

    .line 342
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 343
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "P2pServiceManager->->onReceive->Device status -"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
