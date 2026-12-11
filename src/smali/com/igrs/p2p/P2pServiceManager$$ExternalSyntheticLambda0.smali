.class public final synthetic Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/igrs/p2p/P2pServiceManager;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/igrs/p2p/P2pServiceManager;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;->f$0:Lcom/igrs/p2p/P2pServiceManager;

    iput-object p2, p0, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;->f$0:Lcom/igrs/p2p/P2pServiceManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/igrs/p2p/P2pServiceManager;->lambda$connect$0$com-igrs-p2p-P2pServiceManager(Ljava/lang/String;)V

    return-void
.end method
