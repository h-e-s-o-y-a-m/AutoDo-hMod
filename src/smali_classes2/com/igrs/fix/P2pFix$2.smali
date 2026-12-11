.class Lcom/igrs/fix/P2pFix$2;
.super Ljava/lang/Object;
.source "P2pFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/fix/P2pFix;->rediscover(Lcom/igrs/p2p/P2pManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$manager:Lcom/igrs/p2p/P2pManager;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/igrs/fix/P2pFix$2;->val$manager:Lcom/igrs/p2p/P2pManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/igrs/fix/P2pFix$2;->val$manager:Lcom/igrs/p2p/P2pManager;

    const-string v1, "isConnected"

    invoke-static {v0, v1}, Lcom/igrs/fix/P2pFix;->access$000(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    return-void

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/igrs/fix/P2pFix$2;->val$manager:Lcom/igrs/p2p/P2pManager;

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pManager;->discover()V

    .line 81
    return-void
.end method
