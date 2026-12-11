.class public Lcom/igrs/freelink/MyApplication;
.super Landroid/app/Application;
.source "MyApplication.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/MyApplication$ANRWatchDog;
    }
.end annotation


# static fields
.field private static instance:Lcom/igrs/freelink/MyApplication;


# instance fields
.field public a2dpDevices:Landroid/bluetooth/BluetoothDevice;

.field public carInfo:Lcom/igrs/freelink/entity/CarInfo;

.field private current_device:Lcom/igrs/freelink/entity/Device;

.field public deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public devicesMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/igrs/freelink/entity/Device;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field public isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mActivityStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;>;"
        }
    .end annotation
.end field

.field private mFinalCount:I

.field private operate_device:Lcom/igrs/freelink/entity/Device;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 69
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->mActivityStack:Ljava/util/Stack;

    .line 71
    new-instance v0, Lcom/igrs/freelink/entity/CarInfo;

    invoke-direct {v0}, Lcom/igrs/freelink/entity/CarInfo;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    .line 73
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 76
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    .line 269
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/MyApplication$2;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/MyApplication$2;-><init>(Lcom/igrs/freelink/MyApplication;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/MyApplication;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/freelink/MyApplication;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/igrs/freelink/MyApplication;->getTopActivityByActivityManager()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/freelink/MyApplication;)Landroid/os/Handler;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/igrs/freelink/MyApplication;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/freelink/MyApplication;)Ljava/util/Stack;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/igrs/freelink/MyApplication;->mActivityStack:Ljava/util/Stack;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/freelink/MyApplication;)I
    .locals 0

    .line 66
    iget p0, p0, Lcom/igrs/freelink/MyApplication;->mFinalCount:I

    return p0
.end method

.method static synthetic access$408(Lcom/igrs/freelink/MyApplication;)I
    .locals 2

    .line 66
    iget v0, p0, Lcom/igrs/freelink/MyApplication;->mFinalCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/freelink/MyApplication;->mFinalCount:I

    return v0
.end method

.method static synthetic access$410(Lcom/igrs/freelink/MyApplication;)I
    .locals 2

    .line 66
    iget v0, p0, Lcom/igrs/freelink/MyApplication;->mFinalCount:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/igrs/freelink/MyApplication;->mFinalCount:I

    return v0
.end method

.method public static getInstance()Lcom/igrs/freelink/MyApplication;
    .locals 1

    .line 141
    sget-object v0, Lcom/igrs/freelink/MyApplication;->instance:Lcom/igrs/freelink/MyApplication;

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Lcom/igrs/freelink/MyApplication;

    invoke-direct {v0}, Lcom/igrs/freelink/MyApplication;-><init>()V

    sput-object v0, Lcom/igrs/freelink/MyApplication;->instance:Lcom/igrs/freelink/MyApplication;

    .line 144
    :cond_0
    sget-object v0, Lcom/igrs/freelink/MyApplication;->instance:Lcom/igrs/freelink/MyApplication;

    return-object v0
.end method

.method private getTopActivityByActivityManager()Ljava/lang/String;
    .locals 2

    const-string v0, "activity"

    .line 349
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    .line 350
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 352
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 353
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 354
    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method private registerActivityLifecycle()V
    .locals 1

    .line 404
    new-instance v0, Lcom/igrs/freelink/MyApplication$3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/MyApplication$3;-><init>(Lcom/igrs/freelink/MyApplication;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MyApplication;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized getCurrent_device()Lcom/igrs/freelink/entity/Device;
    .locals 1

    monitor-enter p0

    .line 98
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication;->current_device:Lcom/igrs/freelink/entity/Device;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getOperate_device()Lcom/igrs/freelink/entity/Device;
    .locals 1

    monitor-enter p0

    .line 87
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication;->operate_device:Lcom/igrs/freelink/entity/Device;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getWifiServerIp()Ljava/lang/String;
    .locals 8

    const-string v0, "ApManager routes is null "

    const-string v1, "ApManager properties is null "

    const-string v2, "ApManager network is null "

    const-string v3, "ApManager ConnectivityManager is null "

    .line 364
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/freelink/MyApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "connectivity"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager;

    .line 365
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_0

    move v7, v3

    goto :goto_0

    :cond_0
    move v7, v6

    :goto_0
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz v4, :cond_4

    .line 367
    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v5

    .line 368
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v6

    :goto_1
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 369
    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v2

    .line 370
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    move v3, v6

    :goto_2
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz v2, :cond_4

    .line 372
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v1

    .line 373
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 374
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 375
    :goto_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_4

    .line 376
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/RouteInfo;

    invoke-virtual {v0}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object v0

    .line 377
    instance-of v2, v0, Ljava/net/Inet4Address;

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v2

    if-nez v2, :cond_3

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ApManager line 3="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 380
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :catch_0
    move-exception v0

    .line 387
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    const-string v0, ""

    return-object v0
.end method

.method public onCreate()V
    .locals 6

    const-string v0, "MyApplication---------systemCountryCode:"

    const-string v1, "MyApplication---------simCountryCode:"

    .line 191
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 192
    sput-object p0, Lcom/igrs/freelink/MyApplication;->instance:Lcom/igrs/freelink/MyApplication;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 193
    invoke-static {p0, v2, v3, v3}, Lcom/igrs/common/L;->init(Landroid/content/Context;ZZZ)V

    # hmod: режим «Отладка подключения»
    invoke-static {p0}, Lcom/igrs/fix/DebugLog;->init(Landroid/content/Context;)V

    # hmod: тема (как в системе / светлая / тёмная)
    invoke-static {p0}, Lcom/igrs/fix/Ui;->applyTheme(Landroid/content/Context;)V

    .line 194
    invoke-static {}, Lcom/igrs/p2p/P2pServiceManager;->getInstance()Lcom/igrs/p2p/P2pServiceManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/igrs/p2p/P2pServiceManager;->init(Landroid/content/Context;)Lcom/igrs/p2p/P2pServiceManager;

    .line 195
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/p2p/P2pManager;->init()Lcom/igrs/p2p/P2pManager;

    .line 196
    invoke-static {}, Lcom/igrs/ap/ApManager;->getInstance()Lcom/igrs/ap/ApManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/ap/ApManager;->init()V

    .line 197
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  MANUFACTURER:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " SDK_INT:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 198
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  BRAND:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 199
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  DEVICE:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  BOARD:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 201
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  PRODUCT:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 202
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  MODEL:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  USER:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->USER:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 205
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  VERSION:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 206
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  DEVICE_NAME:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/igrs/freelink/MyApplication;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "device_name"

    invoke-static {v3, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 208
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  isPad:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/igrs/util/BaseUtil;->isPad(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 212
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------btmac:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getBtDevMac()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " key:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getIdentification()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 213
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------brightness:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->get_brightness()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 215
    invoke-static {p0}, Lcom/igrs/util/NetWorkUtil;->getWifiState(Landroid/content/Context;)Z

    move-result v2

    sput-boolean v2, Lcom/igrs/util/RuntimeInfo;->ap_enabled:Z

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------ap_enabled:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v3, Lcom/igrs/util/RuntimeInfo;->ap_enabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    :try_start_0
    const-string v2, "phone"

    .line 220
    invoke-virtual {p0, v2}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 221
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v2

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 224
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    .line 225
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v0, "window"

    .line 233
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 234
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 236
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 237
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 239
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 240
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 242
    sget v2, Lcom/igrs/util/RuntimeInfo;->screenRecordVSize:F

    if-le v0, v1, :cond_0

    .line 248
    sget v2, Lcom/igrs/util/RuntimeInfo;->screenRecordHSize:F

    move v5, v1

    move v1, v0

    move v0, v5

    :cond_0
    int-to-float v3, v0

    mul-float/2addr v3, v2

    int-to-float v4, v1

    div-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v3, v3

    .line 250
    sput v3, Lcom/igrs/util/RuntimeInfo;->mScreenWidth:F

    float-to-int v2, v2

    int-to-float v2, v2

    .line 251
    sput v2, Lcom/igrs/util/RuntimeInfo;->mScreenHeight:F

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MyApplication----------onCreate  dev:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " scr:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->mScreenWidth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->mScreenHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 254
    invoke-static {p0}, Lorg/litepal/LitePal;->initialize(Landroid/content/Context;)V

    .line 266
    invoke-direct {p0}, Lcom/igrs/freelink/MyApplication;->registerActivityLifecycle()V

    return-void
.end method

.method public declared-synchronized setCurrent_device(Lcom/igrs/freelink/entity/Device;)V
    .locals 3

    # autodofix: Wi-Fi без энергосбережения на время сессии с машиной
    invoke-static {p0, p1}, Lcom/igrs/fix/SessionLocks;->onDevice(Landroid/content/Context;Ljava/lang/Object;)V

    const-string v0, "MyApplication----------setCurrent_device  current_device:"

    monitor-enter p0

    .line 102
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " operate_device:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/MyApplication;->operate_device:Lcom/igrs/freelink/entity/Device;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n P2pName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 104
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->getP2pName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n \n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "test"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-static {v1}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 102
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-nez p1, :cond_1

    const-string p1, ""

    .line 107
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    .line 108
    invoke-virtual {p0}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 109
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    const-string v0, "{\"cmd\":-1}"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/NettyClient;->sendCMDMessage([B)V

    .line 110
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->stop()V

    .line 111
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/igrs/freelink/MyApplication$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/MyApplication$1;-><init>(Lcom/igrs/freelink/MyApplication;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string p1, "MyApplication \u505c\u6b62\u6295\u5c4f"

    .line 123
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 126
    :cond_0
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->requestConnectionState()V

    const/4 p1, 0x0

    .line 127
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication;->current_device:Lcom/igrs/freelink/entity/Device;

    const/4 v0, 0x0

    .line 128
    sput-boolean v0, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    .line 129
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 130
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 131
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    .line 132
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/event/SystemEvent;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    # AutoDoFix: сессия закончилась, убираем уведомление о запросе трансляции
    invoke-static {p0}, Lcom/igrs/fix/CaptureLauncher;->cancel(Landroid/content/Context;)V

    goto :goto_0

    .line 134
    :cond_1
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 135
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication;->current_device:Lcom/igrs/freelink/entity/Device;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setOperate_device(Lcom/igrs/freelink/entity/Device;)V
    .locals 2

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 92
    :try_start_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 94
    :cond_0
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication;->operate_device:Lcom/igrs/freelink/entity/Device;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
