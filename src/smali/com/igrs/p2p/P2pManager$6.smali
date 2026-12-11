.class Lcom/igrs/p2p/P2pManager$6;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/p2p/P2pManager;->disconnect()V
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

    .line 387
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager$6;->this$0:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStateAvailable(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-string p1, "WIFI_P2P_DISCOVERY_STOPPED"

    goto :goto_0

    :cond_0
    const-string p1, "WIFI_P2P_DISCOVERY_STARTED"

    :goto_0
    const-string v0, "P2pManager disconnect onDiscoveryStateAvailable "

    .line 390
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
