.class Lcom/igrs/p2p/P2pServiceManager$8;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pServiceManager;->discoverUpnpService()V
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

    .line 255
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$8;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 0

    const-string p1, "Failed adding service discovery request"

    .line 263
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "Added service discovery request"

    .line 258
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
