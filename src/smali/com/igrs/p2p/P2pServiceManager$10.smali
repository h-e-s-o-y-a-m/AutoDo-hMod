.class Lcom/igrs/p2p/P2pServiceManager$10;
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

    .line 274
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$10;->this$0:Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 2

    const-string v0, "Service discovery failed"

    .line 283
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "discoverServices->onFailure->error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 1

    const-string v0, "Service discovery initiated"

    .line 277
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v0, "discoverServices->onSuccess"

    .line 278
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
