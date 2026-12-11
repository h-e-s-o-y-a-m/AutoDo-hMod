.class public final synthetic Lcom/igrs/NettyClient$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/netty/util/concurrent/GenericFutureListener;


# instance fields
.field public final synthetic f$0:[B


# direct methods
.method public synthetic constructor <init>([B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda1;->f$0:[B

    return-void
.end method


# virtual methods
.method public final operationComplete(Lio/netty/util/concurrent/Future;)V
    .locals 1

    iget-object v0, p0, Lcom/igrs/NettyClient$$ExternalSyntheticLambda1;->f$0:[B

    invoke-static {v0, p1}, Lcom/igrs/NettyClient;->lambda$sendSys$1([BLio/netty/util/concurrent/Future;)V

    return-void
.end method
