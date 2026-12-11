.class Lcom/igrs/freelink/service/BaseService$3;
.super Landroid/content/BroadcastReceiver;
.source "BaseService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/BaseService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/BaseService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/BaseService;)V
    .locals 0

    .line 571
    iput-object p1, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 576
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BaseService onReceive---------action:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v0, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    .line 578
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "wifi_state"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 579
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xd

    if-ne p1, p2, :cond_0

    .line 582
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "BaseService onReceive wifiap \u5df2\u6253\u5f00 state:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 583
    sput-boolean v1, Lcom/igrs/util/RuntimeInfo;->ap_enabled:Z

    goto/16 :goto_1

    :cond_0
    const/16 p2, 0xb

    if-ne p1, p2, :cond_e

    .line 586
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "BaseService onReceive wifiap \u5df2\u5173\u95ed state:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 587
    sput-boolean v3, Lcom/igrs/util/RuntimeInfo;->ap_enabled:Z

    goto/16 :goto_1

    :cond_1
    const-string v0, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    .line 589
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v4, 0x2731

    const/4 v5, 0x0

    if-eqz v0, :cond_7

    const-string p1, "android.bluetooth.device.extra.DEVICE"

    .line 590
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    const-string v0, "android.bluetooth.profile.extra.STATE"

    .line 591
    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 593
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "BaseService onReceive->a2dp CONNECTION_STATE_CHANGED hid state:\n EXTRA_PREVIOUS_STATE:"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "android.bluetooth.profile.extra.PREVIOUS_STATE"

    .line 594
    invoke-virtual {p2, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "\n EXTRA_STATE:"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "\n STATE_CONNECTED:"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n EXTRA_DEVICE:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 593
    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 599
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "BaseService onReceive->ACTION_CONNECTION_STATE_CHANGED hid state:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " device\uff1a"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_3

    goto/16 :goto_1

    .line 606
    :cond_3
    iget-object p2, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {p2}, Lcom/igrs/freelink/service/BaseService;->access$000(Lcom/igrs/freelink/service/BaseService;)Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "BaseService onReceive->ACTION_CONNECTION_STATE_CHANGED tryLock 1"

    .line 607
    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 608
    sput-boolean v3, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    .line 609
    iget-object p2, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {p2}, Lcom/igrs/freelink/service/BaseService;->access$000(Lcom/igrs/freelink/service/BaseService;)Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const-string p2, "BaseService->ACTION_CONNECTION_STATE_CHANGED-> LOCK_tcp_connecting.unlock() tcp_connecting set false"

    .line 610
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 612
    :cond_4
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 613
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p2

    iput-object p1, p2, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 614
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/SystemEvent;

    invoke-direct {p2, v4}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 615
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {p1}, Lcom/igrs/freelink/service/BaseService;->access$100(Lcom/igrs/freelink/service/BaseService;)Z

    goto/16 :goto_1

    .line 621
    :cond_5
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getDeviceByA2dp(Landroid/bluetooth/BluetoothDevice;)Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 623
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 624
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iput-object v5, p1, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 625
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 626
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 629
    :cond_6
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 630
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/SystemEvent;

    const/16 v0, 0x2730

    invoke-direct {p2, v0}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_7
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 635
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v6, 0x2774

    const/16 v7, 0x2710

    if-eqz v0, :cond_8

    const-string p1, "android.bluetooth.adapter.extra.STATE"

    .line 636
    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const-string p1, "BaseService onReceive---------\u84dd\u7259\u6b63\u5728\u5173\u95ed\u4e2d"

    .line 652
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_1
    const-string p1, "BaseService onReceive---------\u84dd\u7259\u5df2\u7ecf\u6253\u5f00"

    .line 642
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 643
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 644
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 645
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/SystemEvent;

    invoke-direct {p2, v4}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 646
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array v0, v3, [Ljava/lang/String;

    invoke-direct {p2, v7, v0}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 647
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {p1}, Lcom/igrs/freelink/service/BaseService;->access$100(Lcom/igrs/freelink/service/BaseService;)Z

    goto/16 :goto_1

    :pswitch_2
    const-string p1, "BaseService onReceive---------\u84dd\u7259\u6b63\u5728\u6253\u5f00\u4e2d"

    .line 639
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_3
    const-string p1, "BaseService onReceive---------\u84dd\u7259\u5df2\u7ecf\u5173\u95ed"

    .line 655
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 656
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/ConnectStateEvent;

    const-string v0, "BaseService \u84dd\u7259 \u5173\u95ed"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x66

    invoke-direct {p2, v1, v0}, Lcom/igrs/freelink/event/ConnectStateEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 657
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iput-object v5, p1, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 658
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 659
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->onInit()V

    .line 660
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array v0, v3, [Ljava/lang/String;

    invoke-direct {p2, v6, v0}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_8
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 663
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 664
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "BaseService onReceive- WIFI_STATE_CHANGED_ACTION state:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 667
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/freelink/service/BaseService;->access$202(Lcom/igrs/freelink/service/BaseService;Z)Z

    const/4 p1, 0x4

    .line 668
    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v1, :cond_a

    const/4 p2, 0x3

    if-eq p1, p2, :cond_9

    goto/16 :goto_1

    :cond_9
    const-string p1, "BaseService wifi \u5f00\u542f"

    .line 670
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 671
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/SystemEvent;

    const/16 v0, 0x271f

    invoke-direct {p2, v0}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 672
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array v0, v3, [Ljava/lang/String;

    invoke-direct {p2, v7, v0}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 673
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 674
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 675
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-static {p1}, Lcom/igrs/freelink/service/BaseService;->access$100(Lcom/igrs/freelink/service/BaseService;)Z

    goto :goto_1

    .line 680
    :cond_a
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    const-string p1, "BaseService wifi \u5173\u95ed"

    .line 681
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 682
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p2

    invoke-virtual {p2, v5}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 683
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    new-instance v0, Lcom/igrs/freelink/event/ConnectStateEvent;

    const/16 v1, 0x69

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/igrs/freelink/event/ConnectStateEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 684
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array v0, v3, [Ljava/lang/String;

    invoke-direct {p2, v6, v0}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto :goto_1

    :cond_b
    const-string p2, "android.location.PROVIDERS_CHANGED"

    if-ne p1, p2, :cond_c

    .line 688
    sget-object p1, Lcom/igrs/common/AndroidUtil;->INSTANCE:Lcom/igrs/common/AndroidUtil;

    iget-object p2, p0, Lcom/igrs/freelink/service/BaseService$3;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-virtual {p1, p2}, Lcom/igrs/common/AndroidUtil;->gpsIsOpen(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 690
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array v0, v3, [Ljava/lang/String;

    invoke-direct {p2, v7, v0}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto :goto_1

    :cond_c
    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 692
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 693
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_e

    .line 694
    sput-boolean v3, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    goto :goto_1

    :cond_d
    const-string p2, "android.intent.action.SCREEN_ON"

    .line 696
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_e
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
