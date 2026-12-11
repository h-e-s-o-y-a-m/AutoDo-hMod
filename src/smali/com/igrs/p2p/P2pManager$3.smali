.class Lcom/igrs/p2p/P2pManager$3;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->discover()V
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

    .line 251
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$3;->this$0:Lcom/igrs/p2p/P2pManager;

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
    const-string p1, "P2pManager->discover->onFailure->BUSY"

    .line 269
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "P2pManager->discover->onFailure->P2P_UNSUPPORTED"

    .line 261
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "P2pManager->discover->onFailure->ERROR"

    .line 264
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 265
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/P2pEvent;

    const/16 v1, 0x2763

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "P2pManager->discover->onSuccess"

    .line 254
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
