.class public Lcom/igrs/freelink/service/BaseService;
.super Landroid/app/Service;
.source "BaseService.java"

# interfaces
.implements Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;


# static fields
.field public static tcp_connecting:Z = false


# instance fields
.field private LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

.field private connectCount:I

.field private isConnected:Z

.field private isForeground:Z

.field private isRetry:Z

.field private isRetryConnected:Z

.field private isScreenCapture:Z

.field private isSenVideo:Z

.field private isSend19Or15:Z

.field private language:Ljava/lang/String;

.field private mediaPlayerHandler:Landroid/os/Handler;

.field private wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 80
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 220
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/service/BaseService;->LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

    const/4 v0, 0x0

    .line 361
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isForeground:Z

    .line 393
    iput v0, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    .line 394
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    .line 395
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isConnected:Z

    .line 396
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isRetry:Z

    .line 397
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    .line 398
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    .line 571
    new-instance v1, Lcom/igrs/freelink/service/BaseService$3;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/service/BaseService$3;-><init>(Lcom/igrs/freelink/service/BaseService;)V

    iput-object v1, p0, Lcom/igrs/freelink/service/BaseService;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 700
    iput-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isScreenCapture:Z

    .line 811
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/service/BaseService$4;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/service/BaseService$4;-><init>(Lcom/igrs/freelink/service/BaseService;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/service/BaseService;->mediaPlayerHandler:Landroid/os/Handler;

    const-string v0, "zh"

    .line 823
    iput-object v0, p0, Lcom/igrs/freelink/service/BaseService;->language:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/service/BaseService;)Ljava/util/concurrent/locks/Lock;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/igrs/freelink/service/BaseService;->LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/service/BaseService;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/igrs/freelink/service/BaseService;->isForeground:Z

    return p0
.end method

.method static synthetic access$202(Lcom/igrs/freelink/service/BaseService;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isScreenCapture:Z

    return p1
.end method

.method private registerNetworkConnectChangeReceiver()V
    .locals 2

    .line 722
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 723
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    .line 724
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 725
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 726
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 727
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.location.PROVIDERS_CHANGED"

    .line 728
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    .line 729
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 730
    iget-object v1, p0, Lcom/igrs/freelink/service/BaseService;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/igrs/freelink/service/BaseService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private send19Or15()V
    .locals 5

    .line 837
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenStateChange()V

    .line 838
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 839
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v1, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_0
    const-string v0, "window"

    .line 841
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/BaseService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 843
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 844
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getVideoSize()Landroid/util/Size;

    move-result-object v1

    .line 845
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v2

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    const/4 v4, 0x0

    invoke-interface {v2, v4, v0, v3, v1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->rotation_change(ZIII)V

    :cond_1
    return-void
.end method

.method private setWifiNeverSleep()V
    .locals 6

    .line 100
    invoke-virtual {p0}, Lcom/igrs/freelink/service/BaseService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "wifi_sleep_policy"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 106
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "KeepAliveService---> \u4fee\u6539\u524d\u7684Wifi\u4f11\u7720\u7b56\u7565\u503c WIFI_SLEEP_POLICY="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Lcom/igrs/freelink/service/BaseService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 112
    invoke-virtual {p0}, Lcom/igrs/freelink/service/BaseService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 118
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "---> \u4fee\u6539\u540e\u7684Wifi\u4f11\u7720\u7b56\u7565\u503c WIFI_SLEEP_POLICY="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public audio_change([B)V
    .locals 0

    return-void
.end method

.method public brightness_change(I)V
    .locals 3

    .line 757
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"cmd\":14,\"brightness\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "}"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    return-void
.end method

.method public cmd_change(Ljava/lang/String;)V
    .locals 1

    .line 736
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    return-void
.end method

.method public declared-synchronized onApEventBus(Lcom/igrs/event/ApEvent;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "BaseService->onApEventBus->event p2p_mac:<"

    const-string v1, "BaseService->onApEventBus->TYPE_AP_CONNECT tcp_connected:"

    const-string v2, "BaseService ApEvent="

    monitor-enter p0

    .line 298
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 299
    iget v2, p1, Lcom/igrs/event/ApEvent;->code:I

    const/16 v3, 0x2761

    if-ne v2, v3, :cond_1

    .line 300
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 301
    monitor-exit p0

    return-void

    .line 303
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService;->LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tcp_connecting:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 305
    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    if-nez v1, :cond_2

    const/4 v1, 0x1

    .line 306
    sput-boolean v1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    const-string v1, "BaseService->TcpEvent-> LOCK_tcp_connecting.lock() tcp_connecting set true"

    .line 307
    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 308
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    .line 309
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/igrs/event/ApEvent;->btMac:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 310
    new-instance v0, Lcom/igrs/freelink/service/BaseService$2;

    invoke-direct {v0, p0, p1}, Lcom/igrs/freelink/service/BaseService$2;-><init>(Lcom/igrs/freelink/service/BaseService;Lcom/igrs/event/ApEvent;)V

    .line 351
    invoke-virtual {v0}, Lcom/igrs/freelink/service/BaseService$2;->start()V

    goto :goto_0

    .line 354
    :cond_1
    iget p1, p1, Lcom/igrs/event/ApEvent;->code:I

    const/16 v0, 0x2763

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    .line 355
    sput-boolean p1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 359
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public declared-synchronized onCmdEventBus(Lcom/igrs/event/CmdEvent;)V
    .locals 11
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "BaseService cmd 0xff -->:"

    const-string v1, "BaseService cmd 0xff -->e:"

    const-string v2, "BaseService cmd 16 -->\u6fc0\u6d3b\uff1a"

    const-string v3, "BaseService cmd \u5173\u952e\u5e27\u8bf7\u6c42 -->:"

    const-string v4, "BaseService cmd 0xff 1111-->:"

    const-string v5, "BaseService:-->\u7ed3\u675f\u91c7\u96c6 cmd:"

    const-string v6, " 3857"

    const-string v7, "BaseService:--> cmd:"

    const-string v8, "BaseService->onCmdEventBus->dev_id:"

    monitor-enter p0

    .line 124
    :try_start_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p1, Lcom/igrs/event/CmdEvent;->dev_id:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " msg:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 125
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v8

    invoke-virtual {v8, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    :try_start_1
    new-instance v8, Lorg/json/JSONObject;

    iget-object v9, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-direct {v8, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v9, "cmd"

    .line 128
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 129
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 v6, -0x1

    if-ne v9, v6, :cond_1

    .line 131
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string p1, "state"

    .line 133
    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 135
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const v1, 0x7f0f00da

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Landroid/app/Application;Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 140
    :catch_0
    :cond_0
    :try_start_3
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    goto/16 :goto_1

    :cond_1
    const/4 v5, 0x2

    if-ne v9, v5, :cond_2

    goto/16 :goto_1

    :cond_2
    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ne v9, v5, :cond_4

    const-string p1, "state"

    .line 150
    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 151
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    if-eq p1, v6, :cond_d

    .line 161
    invoke-static {}, Lcom/igrs/freelink/util/Rom;->isOppo()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "OnePlus"

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    # hmod: ошибку HID показываем на всех телефонах, не только Oppo/OnePlus

    .line 163
    :cond_3
    new-instance v0, Lcom/igrs/event/TcpEvent;

    const/16 v1, 0x2766

    invoke-direct {v0, v1, p1}, Lcom/igrs/event/TcpEvent;-><init>(II)V

    .line 164
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_4
    const/16 v5, 0xd

    if-ne v9, v5, :cond_5

    .line 176
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenStateChange()V

    goto/16 :goto_1

    :cond_5
    const/16 v5, 0xe

    if-ne v9, v5, :cond_6

    .line 178
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getBrightness()I

    goto/16 :goto_1

    :cond_6
    const/16 v5, 0x10

    if-ne v9, v5, :cond_9

    .line 180
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->onDismiss()V

    const-string p1, "state"

    .line 181
    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v6, :cond_7

    const-string v0, "\u6210\u529f"

    goto :goto_0

    :cond_7
    const-string v0, "\u5931\u8d25"

    .line 183
    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-nez p1, :cond_8

    const p1, 0x7f0f00c7

    .line 186
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0f00ba

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/freelink/util/ToActivateUtils;->toActivateDialog(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 188
    :cond_8
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/igrs/event/Cmd_0;->activeState:I

    .line 189
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/TcpEvent;

    const/16 v1, 0x2767

    invoke-direct {v0, v1}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_9
    const/16 v2, 0x11

    if-ne v9, v2, :cond_a

    const-string p1, "state"

    .line 192
    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    const-string p1, "language"

    .line 193
    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 194
    invoke-static {}, Lcom/igrs/freelink/util/FaqUtils;->getInstance()Lcom/igrs/freelink/util/FaqUtils;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/igrs/freelink/util/FaqUtils;->upload(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_a
    const/16 v2, 0xf11

    if-ne v9, v2, :cond_b

    .line 196
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 198
    :try_start_4
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    iget-object p1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    const-class v4, Lcom/igrs/freelink/entity/CarInfo;

    invoke-virtual {v3, p1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/entity/CarInfo;

    iput-object p1, v2, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    .line 199
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    invoke-static {}, Lcom/igrs/util/Common;->getSysDate()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Lcom/igrs/freelink/entity/CarInfo;->revTime:Ljava/lang/String;

    .line 200
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    invoke-virtual {v0, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_1
    move-exception p1

    .line 202
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 203
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :cond_b
    const/16 p1, 0x18

    if-ne v9, p1, :cond_c

    const-string p1, "BaseService cmd 24"

    .line 206
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 207
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService;->mediaPlayerHandler:Landroid/os/Handler;

    invoke-virtual {p1, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_1

    :cond_c
    const/16 p1, 0x270f

    if-ne v9, p1, :cond_d

    .line 210
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 212
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->requestKey()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :catch_2
    move-exception p1

    .line 215
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 217
    :cond_d
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 827
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 828
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    .line 829
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BaseService changeLanguage="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 830
    iget-object v0, p0, Lcom/igrs/freelink/service/BaseService;->language:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 831
    iput-object p1, p0, Lcom/igrs/freelink/service/BaseService;->language:Ljava/lang/String;

    .line 832
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const v0, 0x7f0f00d8

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0700c4

    invoke-virtual {p1, v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setNotification(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 2

    # autodofix: foreground-сервис, чтобы система не выгружала процесс во время работы с машиной
    invoke-static {p0}, Lcom/igrs/fix/ServiceForeground;->start(Landroid/app/Service;)V

    .line 85
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BaseService->onCreate 1 this:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 88
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 89
    invoke-direct {p0}, Lcom/igrs/freelink/service/BaseService;->registerNetworkConnectChangeReceiver()V

    .line 90
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/util/ConfigUtil;->setNeedScreenIntent(Z)V

    .line 91
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 92
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/medialib/ScreenRecordManager;->setScreenRecordCallback(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;)V

    .line 93
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    # autodofix: снять foreground и уведомление
    invoke-static {p0}, Lcom/igrs/fix/ServiceForeground;->stop(Landroid/app/Service;)V

    .line 550
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 551
    iget-object v0, p0, Lcom/igrs/freelink/service/BaseService;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/BaseService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 553
    iput-object v1, p0, Lcom/igrs/freelink/service/BaseService;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/service/BaseService;->mediaPlayerHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 556
    invoke-static {}, Lcom/igrs/freelink/util/TTS_player;->getInstance()Lcom/igrs/freelink/util/TTS_player;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/util/TTS_player;->stop(I)V

    .line 557
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    const-string v0, "BaseService->onDestroy start"

    .line 558
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 559
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->unRegisterProfile()V

    .line 560
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/NettyClient;->closeNetty()V

    return-void
.end method

.method public declared-synchronized onP2pEventBus(Lcom/igrs/event/P2pEvent;)V
    .locals 5
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "BaseService->onP2pEventBus->event p2p_mac:<"

    const-string v1, "BaseService->onP2pEventBus->TYPE_P2P_CONNECT tcp_connected:"

    const-string v2, "BaseService->onP2pEventBus->getOperate_device:<"

    const-string v3, "BaseService->onP2pEventBus:"

    monitor-enter p0

    .line 225
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lcom/igrs/event/P2pEvent;->code:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Exception;

    invoke-direct {v4}, Ljava/lang/Exception;-><init>()V

    invoke-static {v4}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 226
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v3

    invoke-virtual {v3, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 227
    iget v3, p1, Lcom/igrs/event/P2pEvent;->code:I

    const/16 v4, 0x2761

    if-eq v3, v4, :cond_1

    const/16 p1, 0x2763

    if-eq v3, p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 291
    sput-boolean p1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    goto/16 :goto_0

    .line 229
    :cond_1
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v3, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    if-nez v3, :cond_2

    goto/16 :goto_1

    .line 233
    :cond_2
    iget-object v2, p0, Lcom/igrs/freelink/service/BaseService;->LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 234
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tcp_connecting:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ip:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->ip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 235
    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    if-nez v1, :cond_3

    .line 236
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V

    const/4 v1, 0x1

    .line 237
    sput-boolean v1, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    .line 238
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    .line 239
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v0, v0, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ">Operate p2p_mac:<"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 240
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v0, v0, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    iget-object v2, v1, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "BaseService->onP2pEventBus->connectTcp->.....4"

    .line 241
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 242
    new-instance v0, Lcom/igrs/freelink/service/BaseService$1;

    invoke-direct {v0, p0, v1, p1}, Lcom/igrs/freelink/service/BaseService$1;-><init>(Lcom/igrs/freelink/service/BaseService;Lcom/igrs/freelink/entity/Device;Lcom/igrs/event/P2pEvent;)V

    .line 283
    invoke-virtual {v0}, Lcom/igrs/freelink/service/BaseService$1;->start()V

    const-string p1, "BaseService->onP2pEventBus->connectTcp->start"

    .line 284
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    .line 230
    :cond_4
    :goto_1
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " p2pDevice:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 231
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 543
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BaseService->onStartCommand->flags:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " startId:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public declared-synchronized onSwitchAppEventBus(Lcom/igrs/freelink/event/SwitchApp;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "isForeground="

    monitor-enter p0

    .line 365
    :try_start_0
    invoke-virtual {p1}, Lcom/igrs/freelink/event/SwitchApp;->isForeground()Z

    move-result p1

    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isForeground:Z

    const-string p1, "BaseService"

    .line 366
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isForeground:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 367
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onSystemEventBus(Lcom/igrs/freelink/event/SystemEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    monitor-enter p0

    .line 371
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    if-eqz p1, :cond_2

    .line 373
    iget v0, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-string p1, "BaseService->onSystemEventBus->TYPE_EXIT"

    .line 374
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 375
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isConnected:Z

    .line 376
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isRetry:Z

    .line 377
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    .line 378
    iget-object v0, p0, Lcom/igrs/freelink/service/BaseService;->mediaPlayerHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 379
    invoke-static {}, Lcom/igrs/freelink/util/TTS_player;->getInstance()Lcom/igrs/freelink/util/TTS_player;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/freelink/util/TTS_player;->stop(I)V

    .line 380
    sget-boolean v0, Lcom/igrs/util/Common;->isMainActivityShow:Z

    if-nez v0, :cond_0

    .line 381
    iget-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isScreenCapture:Z

    if-eqz v0, :cond_0

    .line 382
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->moveToFront(Landroid/content/Context;)V

    .line 385
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/event/DeviceListEvent;

    new-array p1, p1, [Ljava/lang/String;

    const/16 v2, 0x2710

    invoke-direct {v1, v2, p1}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    goto :goto_0

    .line 387
    :cond_1
    iget p1, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    const/16 v0, 0x2739

    if-ne p1, v0, :cond_2

    .line 388
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->setMoon()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onTcpEventBus(Lcom/igrs/event/TcpEvent;)V
    .locals 9
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "BaseService->TcpEvent-> TYPE_TCP_CONNECT dev_id:"

    const-string v1, "BaseService->onBtEventBus->TYPE_BT_CONNECT e:"

    const-string v2, "BaseService->TcpEvent-> TYPE_TCP_REFUSE connectCount="

    const-string v3, "BaseService->TcpEvent-> TYPE_TCP_CONNECT dev_id:"

    const-string v4, "->TcpEvent->"

    monitor-enter p0

    .line 402
    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p1, Lcom/igrs/event/TcpEvent;->code:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 403
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v4

    invoke-virtual {v4, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 404
    iget v4, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v5, 0x2761

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v4, v5, :cond_7

    .line 406
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 408
    :try_start_1
    iput-boolean v8, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    .line 409
    iget-boolean v2, p0, Lcom/igrs/freelink/service/BaseService;->isConnected:Z

    if-nez v2, :cond_0

    .line 410
    iput-boolean v7, p0, Lcom/igrs/freelink/service/BaseService;->isConnected:Z

    goto :goto_0

    .line 411
    :cond_0
    iget-boolean v2, p0, Lcom/igrs/freelink/service/BaseService;->isRetry:Z

    if-eqz v2, :cond_1

    .line 412
    iput-boolean v7, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    .line 413
    iput-boolean v8, p0, Lcom/igrs/freelink/service/BaseService;->isRetry:Z

    .line 414
    iput-boolean v8, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    .line 416
    :cond_1
    :goto_0
    iget-boolean v2, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 417
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "------isRetryConnected="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 418
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 419
    iput-boolean v8, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    .line 420
    iput-boolean v7, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 421
    monitor-exit p0

    return-void

    .line 423
    :cond_2
    :try_start_2
    sput-boolean v7, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 424
    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget v0, v0, Lcom/igrs/event/Cmd_0;->versionCode:I

    sput v0, Lcom/igrs/util/RuntimeInfo;->versionCode:I

    .line 425
    iput v8, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    .line 426
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v0, "BaseService->TcpEvent-> TYPE_TCP_CONNECT getOperate_device is null"

    .line 428
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 429
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v2, p1, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/freelink/entity/Device;

    :cond_3
    if-nez v0, :cond_4

    .line 440
    new-instance v0, Lcom/igrs/freelink/entity/Device;

    invoke-direct {v0}, Lcom/igrs/freelink/entity/Device;-><init>()V

    .line 441
    iget-object v2, p1, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    iput-object v2, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    .line 442
    iget-object v2, p1, Lcom/igrs/event/TcpEvent;->dev_name:Ljava/lang/String;

    iput-object v2, v0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    .line 444
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v3, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/igrs/freelink/entity/Device;->connectTime:J

    .line 447
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    .line 448
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 454
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 455
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 459
    :goto_1
    invoke-static {}, Lcom/igrs/freelink/util/FaqUtils;->getInstance()Lcom/igrs/freelink/util/FaqUtils;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/freelink/util/FaqUtils;->init(Landroid/content/Context;)I

    move-result v0

    .line 460
    iget-object p1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget p1, p1, Lcom/igrs/event/Cmd_0;->faqVersion:I

    if-le v0, p1, :cond_5

    .line 461
    invoke-static {}, Lcom/igrs/freelink/util/FaqUtils;->getInstance()Lcom/igrs/freelink/util/FaqUtils;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/igrs/freelink/util/FaqUtils;->sendFaqInfo(Landroid/content/Context;)V

    .line 480
    :cond_5
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/event/ConnectStateEvent;

    const-string v1, "ScreenRecordService onCreate"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x68

    invoke-direct {v0, v2, v1}, Lcom/igrs/freelink/event/ConnectStateEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 482
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p1, v0, :cond_6

    .line 483
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getResultData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 484
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    :cond_6
    const-string p1, "BaseService->TcpEvent-> TYPE_TCP_CONNECT \u542f\u52a8\u7f16\u7801\u5668"

    .line 487
    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 489
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const/16 v0, 0x780

    const/16 v1, 0x1e

    invoke-virtual {p1, v0, v1, v7}, Lcom/igrs/medialib/ScreenRecordManager;->start(IIZ)V

    const-string p1, "BaseService->TcpEvent-> TYPE_TCP_CONNECT \u542f\u52a8\u7f16\u7801\u5668\u5b8c\u6210"

    .line 495
    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 496
    iput-boolean v7, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    goto/16 :goto_2

    .line 497
    :cond_7
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2760

    if-ne v0, v1, :cond_8

    const-string p1, "BaseService->TcpEvent-> TYPE_TCP_RETRY"

    .line 498
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 499
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 500
    sput-boolean v8, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 501
    iput-boolean v8, p0, Lcom/igrs/freelink/service/BaseService;->isRetryConnected:Z

    .line 502
    iput-boolean v7, p0, Lcom/igrs/freelink/service/BaseService;->isRetry:Z

    goto/16 :goto_2

    .line 503
    :cond_8
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2763

    const/16 v3, 0xbb8

    if-ne v0, v1, :cond_9

    const-string p1, "BaseService->TcpEvent-> TYPE_TCP_FAIL"

    .line 504
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 505
    sput-boolean v8, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 506
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 507
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const v1, 0x7f0f00ed

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, v3}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Landroid/app/Application;Ljava/lang/String;I)V

    goto :goto_2

    .line 508
    :cond_9
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2762

    if-ne v0, v1, :cond_a

    const-string p1, "BaseService->TcpEvent-> TYPE_TCP_DISCONNECT"

    .line 509
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 510
    sput-boolean v8, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 511
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    goto :goto_2

    .line 512
    :cond_a
    iget p1, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v0, 0x2764

    if-ne p1, v0, :cond_c

    .line 513
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 514
    iget p1, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    .line 515
    sput-boolean v8, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 516
    iget p1, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/16 v0, 0x8

    if-ge p1, v0, :cond_b

    const-wide/16 v0, 0x64

    .line 519
    :try_start_4
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :catch_1
    move-exception p1

    .line 521
    :try_start_5
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 524
    :cond_b
    iput v8, p0, Lcom/igrs/freelink/service/BaseService;->connectCount:I

    .line 525
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/NettyClient;->onDestroy()V

    .line 526
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 527
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const v1, 0x7f0f00f4

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, v3}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Landroid/app/Application;Ljava/lang/String;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_c
    :goto_2
    :try_start_6
    const-string p1, "BaseService->TcpEvent-> LOCK_tcp_connecting.unlock() tcp_connecting set false"

    .line 532
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 533
    sput-boolean v8, Lcom/igrs/freelink/service/BaseService;->tcp_connecting:Z

    .line 534
    iget-object p1, p0, Lcom/igrs/freelink/service/BaseService;->LOCK_tcp_connecting:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 539
    :catch_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public rotation_change(ZIII)V
    .locals 0

    .line 806
    iget-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    if-eqz p1, :cond_0

    .line 807
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "{\"cmd\":15,\"ori\":"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "}"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    :cond_0
    return-void
.end method

.method public screen_change(I)V
    .locals 3

    .line 762
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"cmd\":13,\"index\":1002,\"type\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "}"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    return-void
.end method

.method public screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V
    .locals 3

    .line 768
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    if-ne p1, v0, :cond_0

    .line 769
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BaseService screen_state_change STATE_SUCCESS isSenVideo\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 781
    :cond_0
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    if-ne p1, v0, :cond_2

    .line 782
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BaseService----STATE_ENCODE_SUCCESS isSenVideo\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 783
    iget-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    if-eqz p1, :cond_1

    .line 784
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"cmd\":19,\"state\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->get_brightness()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    .line 786
    :cond_1
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const v0, 0x7f0f00d8

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/BaseService;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0700c4

    invoke-virtual {p1, v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setNotification(Ljava/lang/String;I)V

    goto :goto_0

    .line 787
    :cond_2
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_3

    .line 788
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 790
    sput-boolean v2, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 791
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    goto :goto_0

    .line 795
    :cond_3
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    if-ne p1, v0, :cond_4

    .line 796
    sput-boolean v2, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 797
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    goto :goto_0

    .line 798
    :cond_4
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    if-ne p1, v0, :cond_5

    .line 799
    sput-boolean v2, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 800
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public video_change([B)V
    .locals 1

    .line 741
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/NettyClient;->sendVideoMessage([B)V

    .line 742
    iget-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 743
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isSenVideo:Z

    .line 744
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BaseService video_change isSend19Or15\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 745
    iput-boolean p1, p0, Lcom/igrs/freelink/service/BaseService;->isSend19Or15:Z

    .line 746
    invoke-direct {p0}, Lcom/igrs/freelink/service/BaseService;->send19Or15()V

    :cond_0
    return-void
.end method
