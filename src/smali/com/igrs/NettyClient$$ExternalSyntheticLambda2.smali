.class public final synthetic Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/netty/util/concurrent/GenericFutureListener;


# instance fields
.field public final synthetic f$0:Lcom/igrs/NettyClient;

.field public final synthetic f$1:B

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lcom/igrs/NettyClient;B[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$0:Lcom/igrs/NettyClient;

    iput-byte p2, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$1:B

    iput-object p3, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$2:[B

    return-void
.end method


# virtual methods
.method public final operationComplete(Lio/netty/util/concurrent/Future;)V
    .locals 3

    iget-object v0, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$0:Lcom/igrs/NettyClient;

    iget-byte v1, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$1:B

    iget-object v2, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda2;->f$2:[B

    invoke-virtual {v0, v1, v2, p1}, Lcom/igrs/NettyClient;->lambda$sendMsg$2$com-igrs-NettyClient(B[BLio/netty/util/concurrent/Future;)V

    return-void
.end method
