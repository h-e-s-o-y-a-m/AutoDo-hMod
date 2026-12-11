.class Lcom/igrs/p2p/P2pServiceManager$7$1;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/p2p/P2pServiceManager$7;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pServiceManager$7;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$7$1;->this$1:Lcom/igrs/p2p/P2pServiceManager$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 0

    const-string p1, "P2pServiceManager->clearServiceRequests->onFailure"

    .line 244
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "P2pServiceManager->clearServiceRequests->onSuccess"

    .line 239
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
