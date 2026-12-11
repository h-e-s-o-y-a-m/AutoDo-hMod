.class Lcom/igrs/freelink/service/DiscoverService$5;
.super Ljava/lang/Object;
.source "DiscoverService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/DiscoverService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/DiscoverService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/DiscoverService;)V
    .locals 0

    .line 537
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$5;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    .line 542
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$5;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$700(Lcom/igrs/freelink/service/DiscoverService;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long p1, v0, v2

    const/4 v2, 0x0

    if-lez p1, :cond_1

    .line 544
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "DiscoverService check debug---------dif:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 545
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 546
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$5;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    const/4 v0, 0x1

    invoke-virtual {p1, v2, v0}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    .line 548
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$5;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/igrs/freelink/service/DiscoverService;->access$702(Lcom/igrs/freelink/service/DiscoverService;J)J

    .line 551
    :cond_1
    invoke-static {}, Lcom/igrs/p2p/P2pServiceManager;->getInstance()Lcom/igrs/p2p/P2pServiceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V

    .line 552
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$5;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$800(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return v2
.end method
