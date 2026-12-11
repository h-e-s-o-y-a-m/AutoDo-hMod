.class public Lcom/igrs/freelink/DevicesListActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DevicesListActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/DevicesListActivity$ListAdapter;
    }
.end annotation


# instance fields
.field private adapter:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

.field private bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private discoverService:Lcom/igrs/freelink/service/DiscoverService;

.field private layout_state:Landroid/widget/LinearLayout;

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/igrs/freelink/entity/Device;",
            ">;"
        }
    .end annotation
.end field

.field private listView:Landroid/widget/ListView;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private serviceConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    .line 56
    new-instance v0, Lcom/igrs/freelink/DevicesListActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/DevicesListActivity$1;-><init>(Lcom/igrs/freelink/DevicesListActivity;)V

    iput-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->serviceConnection:Landroid/content/ServiceConnection;

    .line 120
    new-instance v0, Lcom/igrs/freelink/DevicesListActivity$3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/DevicesListActivity$3;-><init>(Lcom/igrs/freelink/DevicesListActivity;)V

    iput-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/DevicesListActivity;)Lcom/igrs/freelink/service/DiscoverService;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/igrs/freelink/DevicesListActivity;->discoverService:Lcom/igrs/freelink/service/DiscoverService;

    return-object p0
.end method

.method static synthetic access$002(Lcom/igrs/freelink/DevicesListActivity;Lcom/igrs/freelink/service/DiscoverService;)Lcom/igrs/freelink/service/DiscoverService;
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->discoverService:Lcom/igrs/freelink/service/DiscoverService;

    return-object p1
.end method

.method static synthetic access$100(Lcom/igrs/freelink/DevicesListActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/igrs/freelink/DevicesListActivity;->refresh()V

    return-void
.end method

.method private refresh()V
    .locals 5

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 160
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 161
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/igrs/freelink/entity/Device;

    .line 162
    iget-object v3, p0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "address Key:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " name:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v2, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mac:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 167
    iget-object v1, p0, Lcom/igrs/freelink/DevicesListActivity;->adapter:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    invoke-virtual {v1}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->notifyDataSetChanged()V

    .line 168
    throw v0

    .line 167
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->adapter:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    invoke-virtual {v0}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->notifyDataSetChanged()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 74
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    const p1, 0x7f0b001d

    .line 75
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/DevicesListActivity;->setContentView(I)V

    const p1, 0x7f080105

    .line 77
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/DevicesListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->layout_state:Landroid/widget/LinearLayout;

    .line 78
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const p1, 0x7f0800dc

    .line 80
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/DevicesListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/DevicesListActivity$2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/DevicesListActivity$2;-><init>(Lcom/igrs/freelink/DevicesListActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080110

    .line 87
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/DevicesListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->listView:Landroid/widget/ListView;

    .line 88
    new-instance p1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    invoke-direct {p1, p0}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;-><init>(Lcom/igrs/freelink/DevicesListActivity;)V

    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->adapter:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    .line 89
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 90
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->layout_state:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 92
    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.device.action.FOUND"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    .line 93
    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.bluetooth.hiddevice.profile.action.CONNECTION_STATE_CHANGED"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.bluetooth.adapter.action.DISCOVERY_FINISHED"

    .line 96
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.ACTION_SHUTDOWN"

    .line 97
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, p1}, Lcom/igrs/freelink/DevicesListActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 99
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity;->discoverService:Lcom/igrs/freelink/service/DiscoverService;

    if-nez p1, :cond_0

    .line 100
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 101
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->serviceConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/igrs/freelink/DevicesListActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 104
    :cond_0
    invoke-direct {p0}, Lcom/igrs/freelink/DevicesListActivity;->refresh()V

    .line 105
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 111
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 112
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->serviceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/DevicesListActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 113
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/DevicesListActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 115
    iput-object v0, p0, Lcom/igrs/freelink/DevicesListActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 117
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized onDeviceListEventBus(Lcom/igrs/freelink/event/DeviceListEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "onDeviceListEventBus:::::"

    monitor-enter p0

    .line 293
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 294
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 295
    invoke-direct {p0}, Lcom/igrs/freelink/DevicesListActivity;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
