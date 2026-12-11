.class Lcom/igrs/fix/P2pFix$1;
.super Ljava/lang/Object;
.source "P2pFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/fix/P2pFix;->retryConnect(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$address:Ljava/lang/String;

.field final synthetic val$manager:Lcom/igrs/p2p/P2pManager;


# direct methods
.method constructor <init>(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/igrs/fix/P2pFix$1;->val$manager:Lcom/igrs/p2p/P2pManager;

    iput-object p2, p0, Lcom/igrs/fix/P2pFix$1;->val$address:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/igrs/fix/P2pFix$1;->val$manager:Lcom/igrs/p2p/P2pManager;

    iget-object v1, p0, Lcom/igrs/fix/P2pFix$1;->val$address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/igrs/p2p/P2pManager;->connect(Ljava/lang/String;)V

    .line 56
    return-void
.end method
