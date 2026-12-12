.class public Lcom/igrs/freelink/service/DiscoverService;
.super Landroid/app/Service;
.source "DiscoverService.java"

# interfaces
.implements Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/service/DiscoverService$BondBinder;
    }
.end annotation


# instance fields
.field private LOCK_FINDDEVICE:Ljava/lang/Object;

.field private PERMISSIONS:[Ljava/lang/String;

.field private final binder:Lcom/igrs/freelink/service/DiscoverService$BondBinder;

.field private bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

.field private broadcastReceiver:Landroid/content/BroadcastReceiver;

.field private buffer:Ljava/nio/ByteBuffer;

.field private callback:Landroid/bluetooth/le/ScanCallback;

.field private discoverHandler:Landroid/os/Handler;

.field private lastScan:J

.field lastScanTime:J

.field private scanDevices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/igrs/freelink/entity/Device;",
            ">;"
        }
    .end annotation
.end field

.field private scanFilterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;"
        }
    .end annotation
.end field

.field private scanHandler:Landroid/os/Handler;

.field private uiHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 58
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanFilterList:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->LOCK_FINDDEVICE:Ljava/lang/Object;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanDevices:Ljava/util/Map;

    .line 160
    new-instance v0, Lcom/igrs/freelink/service/DiscoverService$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/service/DiscoverService$1;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    const-wide/16 v0, 0x0

    .line 180
    iput-wide v0, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScanTime:J

    const/16 v2, 0x1f

    .line 267
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->buffer:Ljava/nio/ByteBuffer;

    .line 269
    new-instance v2, Lcom/igrs/freelink/service/DiscoverService$2;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/service/DiscoverService$2;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    iput-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    .line 364
    new-instance v2, Landroid/os/Handler;

    new-instance v3, Lcom/igrs/freelink/service/DiscoverService$3;

    invoke-direct {v3, p0}, Lcom/igrs/freelink/service/DiscoverService$3;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->discoverHandler:Landroid/os/Handler;

    .line 514
    new-instance v2, Landroid/os/Handler;

    new-instance v3, Lcom/igrs/freelink/service/DiscoverService$4;

    invoke-direct {v3, p0}, Lcom/igrs/freelink/service/DiscoverService$4;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    .line 536
    iput-wide v0, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScan:J

    .line 537
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/service/DiscoverService$5;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/service/DiscoverService$5;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanHandler:Landroid/os/Handler;

    .line 587
    new-instance v0, Lcom/igrs/freelink/service/DiscoverService$BondBinder;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/service/DiscoverService$BondBinder;-><init>(Lcom/igrs/freelink/service/DiscoverService;)V

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->binder:Lcom/igrs/freelink/service/DiscoverService$BondBinder;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/service/DiscoverService;)Landroid/bluetooth/le/BluetoothLeScanner;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    return-object p0
.end method

.method static synthetic access$002(Lcom/igrs/freelink/service/DiscoverService;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    return-object p1
.end method

.method static synthetic access$100(Lcom/igrs/freelink/service/DiscoverService;)Landroid/bluetooth/le/ScanCallback;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->buffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->discoverHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/freelink/service/DiscoverService;)Ljava/lang/Object;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->LOCK_FINDDEVICE:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/freelink/service/DiscoverService;)Ljava/util/Map;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanDevices:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/igrs/freelink/service/DiscoverService;)J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScan:J

    return-wide v0
.end method

.method static synthetic access$702(Lcom/igrs/freelink/service/DiscoverService;J)J
    .locals 0

    .line 58
    iput-wide p1, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScan:J

    return-wide p1
.end method

.method static synthetic access$800(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private checkPrm()Z
    .locals 6

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    if-lt v1, v2, :cond_0

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    const-string v2, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v5, "android.permission.BLUETOOTH_SCAN"

    .line 111
    filled-new-array {v5, v1, v2, v4, v3}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->PERMISSIONS:[Ljava/lang/String;

    goto :goto_0

    .line 119
    :cond_0
    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->PERMISSIONS:[Ljava/lang/String;

    .line 124
    :goto_0
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->PERMISSIONS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 125
    invoke-static {p0, v4}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_1

    .line 126
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 133
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 134
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "DiscoverService->onBind-----"

    .line 562
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 563
    invoke-virtual {p0, p1, v0}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    .line 564
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->binder:Lcom/igrs/freelink/service/DiscoverService$BondBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 67
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "DiscoverService->onCreate"

    .line 68
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 77
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 79
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 81
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/igrs/freelink/service/DiscoverService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 82
    invoke-virtual {p0, v0, v0}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    .line 83
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 84
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 85
    invoke-static {}, Lcom/igrs/p2p/P2pServiceManager;->getInstance()Lcom/igrs/p2p/P2pServiceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/p2p/P2pServiceManager;->setOnP2pCallBack(Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;)V

    .line 86
    invoke-static {}, Lcom/igrs/p2p/P2pServiceManager;->getInstance()Lcom/igrs/p2p/P2pServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/p2p/P2pServiceManager;->discoverDnsSdService()V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    const-string v0, "DiscoverService->onDestroy-----"

    .line 569
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 570
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 571
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 572
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->discoverHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 573
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 574
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/DiscoverService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 575
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 577
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 578
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_1

    .line 579
    iget-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v2}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 580
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 581
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    .line 583
    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onDeviceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 592
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/freelink/entity/Device;

    if-nez v0, :cond_0

    .line 594
    new-instance v0, Lcom/igrs/freelink/entity/Device;

    invoke-direct {v0}, Lcom/igrs/freelink/entity/Device;-><init>()V

    .line 595
    iput-object p2, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    .line 596
    iput-object p1, v0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    .line 598
    :cond_0
    iput-object p3, v0, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    .line 599
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 600
    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/igrs/freelink/entity/Device;->port:I

    .line 602
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "onDeviceInfo device:"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "DiscoverService"

    invoke-static {p3, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    iput-wide p3, v0, Lcom/igrs/freelink/entity/Device;->updateTime:J

    .line 604
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->scanDevices:Ljava/util/Map;

    iget-object p3, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->onCheckA2DpDevice()V

    return-void
.end method

.method public declared-synchronized onDeviceListEventBus(Lcom/igrs/freelink/event/DeviceListEvent;)V
    .locals 5
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "DeviceListEvent  code="

    monitor-enter p0

    .line 91
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/igrs/freelink/event/DeviceListEvent;->code:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 93
    iget v0, p1, Lcom/igrs/freelink/event/DeviceListEvent;->code:I

    const/16 v1, 0x2710

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 94
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 95
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/freelink/entity/Device;

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/igrs/freelink/entity/Device;->updateTime:J

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/freelink/service/DiscoverService;->stopScan()V

    const/4 p1, 0x1

    .line 99
    invoke-virtual {p0, p1, p1}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    .line 100
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1

    .line 101
    :cond_1
    iget p1, p1, Lcom/igrs/freelink/event/DeviceListEvent;->code:I

    const/16 v0, 0x2774

    if-ne p1, v0, :cond_2

    .line 102
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->scanHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 103
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 104
    invoke-virtual {p0}, Lcom/igrs/freelink/service/DiscoverService;->stopFindUser()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiscoverService onStartCommand flags:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " startId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 157
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 0

    .line 139
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    .line 144
    invoke-super {p0, p1}, Landroid/app/Service;->onTrimMemory(I)V

    return-void
.end method

.method public declared-synchronized startScan(ZZ)Z
    .locals 9

    # hmod: во время сессии не искать машины по BLE
    invoke-static {}, Lcom/igrs/fix/SessionQuiet;->blockBleScan()Z

    move-result v0

    if-eqz v0, :hmod_scan_go

    invoke-virtual {p0}, Lcom/igrs/freelink/service/DiscoverService;->stopScan()V

    const/4 v0, 0x0

    return v0

    :hmod_scan_go

    const-string v0, "DiscoverService->startScan->isClean:"

    const-string v1, "DiscoverService->startScan-----start dif:"

    const-string v2, "DiscoverService->startScan-----e:"

    monitor-enter p0

    .line 183
    :try_start_0
    invoke-direct {p0}, Lcom/igrs/freelink/service/DiscoverService;->checkPrm()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    if-nez v3, :cond_0

    .line 184
    monitor-exit p0

    return v4

    .line 187
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    const-string v5, "lastScanTime"

    invoke-virtual {v3, v5}, Lcom/igrs/util/ConfigUtil;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScanTime:J

    .line 188
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScanTime:J

    sub-long/2addr v5, v7

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lcom/igrs/freelink/service/DiscoverService;->stopScan()V

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " isFront:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "test"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 194
    new-instance p1, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {p1}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v0, 0x2

    if-eqz p2, :cond_1

    move p2, v0

    goto :goto_0

    :cond_1
    move p2, v4

    .line 198
    :goto_0
    invoke-virtual {p1, p2}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 199
    invoke-virtual {p1, v0}, Landroid/bluetooth/le/ScanSettings$Builder;->setMatchMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    const/4 p2, 0x1

    .line 200
    invoke-virtual {p1, p2}, Landroid/bluetooth/le/ScanSettings$Builder;->setCallbackType(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 201
    invoke-virtual {p1, p2}, Landroid/bluetooth/le/ScanSettings$Builder;->setLegacy(Z)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 203
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isOffloadedScanBatchingSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x0

    .line 206
    invoke-virtual {p1, v0, v1}, Landroid/bluetooth/le/ScanSettings$Builder;->setReportDelay(J)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 209
    :cond_2
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanFilterList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 210
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanFilterList:Ljava/util/List;

    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    new-instance v3, Landroid/os/ParcelUuid;

    const-string v5, "0000180a-0000-1000-8000-00805f9b34fb"

    .line 212
    invoke-static {v5}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    invoke-virtual {v1, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v1

    .line 213
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v1

    .line 210
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->scanFilterList:Ljava/util/List;

    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    const-string v3, "0215E4C8A4FCF68B470D959F"

    .line 219
    invoke-static {v3}, Lcom/igrs/common/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    const/16 v5, 0x4c

    .line 217
    invoke-virtual {v1, v5, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setManufacturerData(I[B)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v1

    .line 223
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v1

    .line 215
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p1

    .line 227
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 228
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->scanFilterList:Ljava/util/List;

    iget-object v3, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1, p1, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    .line 229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScanTime:J

    .line 230
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const-string v0, "lastScanTime"

    iget-wide v5, p0, Lcom/igrs/freelink/service/DiscoverService;->lastScanTime:J

    invoke-virtual {p1, v0, v5, v6}, Lcom/igrs/util/ConfigUtil;->setLong(Ljava/lang/String;J)V

    .line 231
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->scanHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x2710

    invoke-virtual {p1, v4, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 232
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 233
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService;->uiHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 235
    monitor-exit p0

    return p2

    :catch_0
    move-exception p1

    .line 237
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 238
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 239
    monitor-exit p0

    return v4

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public stopFindUser()V
    .locals 4

    const-string v0, "DiscoverService->stopScan e:"

    const/4 v1, 0x0

    .line 257
    :try_start_0
    iget-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v2, :cond_0

    .line 258
    iget-object v3, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v2, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    :cond_0
    :goto_0
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v2

    .line 261
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    .line 263
    :goto_2
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 264
    throw v0
.end method

.method public stopScan()V
    .locals 4

    const-string v0, "DiscoverService->stopScan e:"

    const/4 v1, 0x0

    .line 245
    :try_start_0
    iget-object v2, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v2, :cond_0

    .line 246
    iget-object v3, p0, Lcom/igrs/freelink/service/DiscoverService;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v2, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    :cond_0
    :goto_0
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v2

    .line 249
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    .line 251
    :goto_2
    iput-object v1, p0, Lcom/igrs/freelink/service/DiscoverService;->bluetoothLeScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 252
    throw v0
.end method

.method public stopService(Landroid/content/Intent;)Z
    .locals 0

    .line 149
    invoke-super {p0, p1}, Landroid/app/Service;->stopService(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method
