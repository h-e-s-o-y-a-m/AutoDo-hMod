.class Lcom/igrs/p2p/P2pServiceManager$1;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->startUpnpService()V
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

    .line 93
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$1;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "P2pServiceManager->addLocalService->onFailure->BUSY"

    .line 110
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "P2pServiceManager->addLocalService->onFailure->P2P_UNSUPPORTED"

    .line 103
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "P2pServiceManager->addLocalService->onFailure->ERROR"

    .line 106
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "P2pServiceManager->addLocalService->onSuccess"

    .line 96
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
