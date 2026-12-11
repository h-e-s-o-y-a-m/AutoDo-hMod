.class Lcom/igrs/freelink/service/DiscoverService$4;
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

    .line 514
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$4;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 7

    .line 517
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 518
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$4;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$400(Lcom/igrs/freelink/service/DiscoverService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 519
    :try_start_0
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService$4;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v1}, Lcom/igrs/freelink/service/DiscoverService;->access$500(Lcom/igrs/freelink/service/DiscoverService;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/igrs/freelink/entity/Device;

    .line 520
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, v2, Lcom/igrs/freelink/entity/Device;->updateTime:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3a98

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DiscoverService uiHandler device="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v2, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 522
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService$4;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v1}, Lcom/igrs/freelink/service/DiscoverService;->access$500(Lcom/igrs/freelink/service/DiscoverService;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, v2, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    :cond_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 528
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v1, Lcom/igrs/freelink/event/SystemEvent;

    const/16 v2, 0x2715

    invoke-direct {v1, v2}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 530
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$4;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$600(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 526
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
