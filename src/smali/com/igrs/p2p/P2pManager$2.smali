.class Lcom/igrs/p2p/P2pManager$2;
.super Ljava/lang/Thread;
.source "P2pManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->connect()V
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

    .line 199
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 202
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 203
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v0}, Lcom/igrs/p2p/P2pManager;->access$400(Lcom/igrs/p2p/P2pManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 204
    :try_start_0
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/igrs/p2p/P2pManager;->access$002(Lcom/igrs/p2p/P2pManager;Z)Z

    .line 205
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/igrs/p2p/P2pManager;->access$602(Lcom/igrs/p2p/P2pManager;Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 207
    :cond_0
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$600(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 208
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$800(Lcom/igrs/p2p/P2pManager;)I

    move-result v1

    if-lez v1, :cond_1

    .line 209
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {v1}, Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V

    goto :goto_0

    .line 211
    :cond_1
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$808(Lcom/igrs/p2p/P2pManager;)I

    .line 212
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {v1}, Lcom/igrs/p2p/P2pManager;->discover()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 215
    :goto_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "P2pManager connect>-------wait---FindMe----------waitFindMe="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v2}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 216
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$400(Lcom/igrs/p2p/P2pManager;)Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v2, 0xfa0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 218
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "P2pManager connect>-------wait---FindMe--out-------e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 220
    :goto_1
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$600(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager$2;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {v1}, Lcom/igrs/p2p/P2pManager;->access$000(Lcom/igrs/p2p/P2pManager;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 240
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
