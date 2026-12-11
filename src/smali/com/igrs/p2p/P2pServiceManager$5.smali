.class Lcom/igrs/p2p/P2pServiceManager$5;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V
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

    .line 210
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$5;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 0

    const-string p1, "P2pServiceManager->Failed adding service discovery request"

    .line 218
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "P2pServiceManager->Added service discovery request"

    .line 213
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
