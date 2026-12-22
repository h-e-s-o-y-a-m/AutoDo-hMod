.class final Lcom/igrs/fix/VideoGate$WritableCheck;
.super Ljava/lang/Object;
.source "VideoGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/VideoGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "WritableCheck"
.end annotation


# instance fields
.field final channel:Lio/netty/channel/Channel;


# direct methods
.method constructor <init>(Lio/netty/channel/Channel;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/igrs/fix/VideoGate$WritableCheck;->channel:Lio/netty/channel/Channel;

    .line 92
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 96
    invoke-static {}, Lcom/igrs/fix/VideoGate;->access$000()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/igrs/fix/VideoGate$WritableCheck;->channel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->isActive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/igrs/fix/VideoGate$WritableCheck;->channel:Lio/netty/channel/Channel;

    invoke-interface {v0}, Lio/netty/channel/Channel;->isWritable()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/igrs/fix/VideoGate;->access$100()V

    goto :goto_0

    .line 98
    :cond_1
    invoke-static {}, Lcom/igrs/fix/VideoGate;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 99
    :goto_0
    return-void

    .line 96
    :cond_2
    :goto_1
    return-void
.end method
