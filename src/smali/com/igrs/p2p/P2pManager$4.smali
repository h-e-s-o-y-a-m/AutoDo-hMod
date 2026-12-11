.class Lcom/igrs/p2p/P2pManager$4;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->connect(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/p2p/P2pManager;

.field final synthetic val$deviceAddress:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$4;->this$0:Lcom/igrs/p2p/P2pManager;

    iput-object p2, p0, Lcom/igrs/p2p/P2pManager$4;->val$deviceAddress:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 3

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "P2pManager->connect->onFailure->BUSY"

    .line 324
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "P2pManager->connect->onFailure->P2P_UNSUPPORTED"

    .line 317
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "P2pManager->connect->onFailure->ERROR"

    .line 320
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 327
    :goto_0
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$4;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-static {p1}, Lcom/igrs/p2p/P2pManager;->access$900(Lcom/igrs/p2p/P2pManager;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "P2pManager->connect->onFailure->sleep 2000 retry"

    .line 328
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    # AutoDoFix: без SystemClock.sleep(2000) на главном потоке
    .line 330
    iget-object p1, p0, Lcom/igrs/p2p/P2pManager$4;->this$0:Lcom/igrs/p2p/P2pManager;

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$4;->val$deviceAddress:Ljava/lang/String;

    # AutoDoFix: отложенный повтор с лимитом вместо немедленного бесконечного
    invoke-static {p1, v0}, Lcom/igrs/fix/P2pFix;->retryConnect(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string p1, "P2pManager->connect->onFailure->retry fail"

    .line 332
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 333
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/P2pEvent;

    const/16 v1, 0x2763

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public onSuccess()V
    .locals 2

    # AutoDoFix: подключение удалось, счётчики повторов с нуля
    invoke-static {}, Lcom/igrs/fix/P2pFix;->onConnectSuccess()V

    .line 309
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager$4;->this$0:Lcom/igrs/p2p/P2pManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/p2p/P2pManager;->access$902(Lcom/igrs/p2p/P2pManager;Z)Z

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager connect->onSuccess ser_p2p_mac:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method
