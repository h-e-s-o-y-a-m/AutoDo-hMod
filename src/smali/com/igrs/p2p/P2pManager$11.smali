.class Lcom/igrs/p2p/P2pManager$11;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->checkP2pState()V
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

    .line 469
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$11;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkInfoAvailable(Landroid/net/NetworkInfo;)V
    .locals 2

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager------------checkP2pState------------networkInfo:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    return-void
.end method
