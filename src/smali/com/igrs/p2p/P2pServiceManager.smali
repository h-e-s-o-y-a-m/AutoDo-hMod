.class public Lcom/igrs/p2p/P2pServiceManager;
.super Ljava/lang/Object;
.source "P2pServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;
    }
.end annotation


# static fields
.field public static final SERVICE_INSTANCE:Ljava/lang/String; = "_freelink"

.field private static instance:Lcom/igrs/p2p/P2pServiceManager;


# instance fields
.field private LOCK_FINDDEVICE:Ljava/lang/Object;

.field private SERVER_PORT:Ljava/lang/String;

.field final buddies:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

.field private connectCount:I

.field private connectionInfoListener:Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;

.field context:Landroid/content/Context;

.field private final intentFilter:Landroid/content/IntentFilter;

.field private isConnected:Z

.field mManager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private olderTime:J

.field private onP2pCallBack:Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;

.field private p2pDevice:Lcom/igrs/p2p/P2pDevice;

.field private peerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/p2p/WifiP2pDevice;",
            ">;"
        }
    .end annotation
.end field

.field private receiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->LOCK_FINDDEVICE:Ljava/lang/Object;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->peerList:Ljava/util/List;

    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    const-string v0, "7789"

    .line 81
    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->SERVER_PORT:Ljava/lang/String;

    .line 148
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->buddies:Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    .line 198
    iput-wide v0, p0, Lcom/igrs/p2p/P2pServiceManager;->olderTime:J

    .line 295
    new-instance v0, Lcom/igrs/p2p/P2pServiceManager$11;

    invoke-direct {v0, p0}, Lcom/igrs/p2p/P2pServiceManager$11;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->connectionInfoListener:Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;

    .line 320
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->intentFilter:Landroid/content/IntentFilter;

    .line 321
    new-instance v0, Lcom/igrs/p2p/P2pServiceManager$12;

    invoke-direct {v0, p0}, Lcom/igrs/p2p/P2pServiceManager$12;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v0, 0x0

    .line 379
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pServiceManager;->isConnected:Z

    const-string v0, "P2pServiceManager:-->\u6784\u9020"

    .line 55
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/igrs/p2p/P2pServiceManager;->onP2pCallBack:Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/p2p/P2pServiceManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/p2p/P2pServiceManager;)Lcom/igrs/p2p/P2pDevice;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/igrs/p2p/P2pServiceManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    return-object p0
.end method

.method static synthetic access$202(Lcom/igrs/p2p/P2pServiceManager;Lcom/igrs/p2p/P2pDevice;)Lcom/igrs/p2p/P2pDevice;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    return-object p1
.end method

.method static synthetic access$302(Lcom/igrs/p2p/P2pServiceManager;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/igrs/p2p/P2pServiceManager;->isConnected:Z

    return p1
.end method

.method private connectP2P(Ljava/lang/String;)V
    .locals 3

    .line 382
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    .line 383
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 384
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->describeContents()I

    .line 385
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p1, v1, :cond_0

    .line 386
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getGroupOwnerBand()I

    :cond_0
    const/4 p1, 0x0

    .line 388
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    .line 389
    iget-object v1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iput p1, v1, Landroid/net/wifi/WpsInfo;->setup:I

    .line 390
    iget-object p1, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$13;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$13;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {p1, v1, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/p2p/P2pServiceManager;
    .locals 2

    .line 59
    sget-object v0, Lcom/igrs/p2p/P2pServiceManager;->instance:Lcom/igrs/p2p/P2pServiceManager;

    if-nez v0, :cond_1

    .line 60
    const-class v0, Lcom/igrs/p2p/P2pServiceManager;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-object v1, Lcom/igrs/p2p/P2pServiceManager;->instance:Lcom/igrs/p2p/P2pServiceManager;

    if-nez v1, :cond_0

    .line 62
    new-instance v1, Lcom/igrs/p2p/P2pServiceManager;

    invoke-direct {v1}, Lcom/igrs/p2p/P2pServiceManager;-><init>()V

    sput-object v1, Lcom/igrs/p2p/P2pServiceManager;->instance:Lcom/igrs/p2p/P2pServiceManager;

    .line 64
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 66
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/p2p/P2pServiceManager;->instance:Lcom/igrs/p2p/P2pServiceManager;

    return-object v0
.end method


# virtual methods
.method public connect(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 350
    iput v0, p0, Lcom/igrs/p2p/P2pServiceManager;->connectCount:I

    .line 351
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pServiceManager;->isConnected:Z

    .line 352
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v0

    .line 353
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2pServiceManager connect isHot="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 355
    invoke-static {}, Lcom/igrs/ap/ApManager;->getInstance()Lcom/igrs/ap/ApManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/ap/ApManager;->connect()V

    return-void

    .line 358
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "P2pServiceManager connect>-----deviceAddress is null break;"

    .line 359
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    .line 362
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/igrs/p2p/P2pServiceManager$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/p2p/P2pServiceManager;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 376
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public disconnect()V
    .locals 3

    .line 419
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$14;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$14;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public discoverDnsSdService()V
    .locals 4

    .line 151
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_0

    const-string v0, "P2pServiceManager->discoverService->-----mManager is null  break"

    .line 152
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "P2pServiceManager->discoverService->-------"

    .line 155
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 156
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$3;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$3;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    new-instance v3, Lcom/igrs/p2p/P2pServiceManager$4;

    invoke-direct {v3, p0}, Lcom/igrs/p2p/P2pServiceManager$4;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->setDnsSdResponseListeners(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;)V

    .line 195
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V

    return-void
.end method

.method public discoverServices()V
    .locals 4

    # hmod: во время сессии не искать службы Wi-Fi Direct
    invoke-static {}, Lcom/igrs/fix/SessionQuiet;->blockP2pServices()Z

    move-result v0

    if-eqz v0, :hmod_p2p_go

    return-void

    :hmod_p2p_go

    .line 201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/p2p/P2pServiceManager;->olderTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 204
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/p2p/P2pServiceManager;->olderTime:J

    .line 205
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_1

    const-string v0, "P2pServiceManager->discoverServices->-----mManager is null  break"

    .line 206
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    .line 209
    :cond_1
    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {}, Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;->newInstance()Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;

    move-result-object v2

    new-instance v3, Lcom/igrs/p2p/P2pServiceManager$5;

    invoke-direct {v3, p0}, Lcom/igrs/p2p/P2pServiceManager$5;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->addServiceRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 222
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$6;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$6;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 233
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/igrs/p2p/P2pServiceManager$7;

    invoke-direct {v1, p0}, Lcom/igrs/p2p/P2pServiceManager$7;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public discoverUpnpService()V
    .locals 4

    const-string v0, "P2pServiceManager->discoverService->-------"

    .line 253
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {}, Landroid/net/wifi/p2p/nsd/WifiP2pUpnpServiceRequest;->newInstance()Landroid/net/wifi/p2p/nsd/WifiP2pUpnpServiceRequest;

    move-result-object v2

    new-instance v3, Lcom/igrs/p2p/P2pServiceManager$8;

    invoke-direct {v3, p0}, Lcom/igrs/p2p/P2pServiceManager$8;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->addServiceRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 267
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$9;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$9;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->setUpnpServiceResponseListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$UpnpServiceResponseListener;)V

    .line 274
    iget-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pServiceManager$10;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pServiceManager$10;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public init(Landroid/content/Context;)Lcom/igrs/p2p/P2pServiceManager;
    .locals 3

    .line 70
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager;->context:Landroid/content/Context;

    const-string v0, "wifip2p"

    .line 71
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object v0, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 78
    invoke-static {}, Lcom/igrs/p2p/P2pServiceManager;->getInstance()Lcom/igrs/p2p/P2pServiceManager;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$connect$0$com-igrs-p2p-P2pServiceManager(Ljava/lang/String;)V
    .locals 2

    .line 363
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/p2p/P2pServiceManager;->isConnected:Z

    if-nez v0, :cond_1

    .line 364
    iget v0, p0, Lcom/igrs/p2p/P2pServiceManager;->connectCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/p2p/P2pServiceManager;->connectCount:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    goto :goto_1

    .line 368
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pServiceManager;->discoverServices()V

    .line 369
    invoke-direct {p0, p1}, Lcom/igrs/p2p/P2pServiceManager;->connectP2P(Ljava/lang/String;)V

    const-wide/16 v0, 0x1388

    .line 371
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 373
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public setOnP2pCallBack(Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;)V
    .locals 0

    .line 436
    iput-object p1, p0, Lcom/igrs/p2p/P2pServiceManager;->onP2pCallBack:Lcom/igrs/p2p/P2pServiceManager$OnP2pCallBack;

    return-void
.end method

.method public startDnsSdService()V
    .locals 4

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 120
    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->SERVER_PORT:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "listenport"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v1, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v2, "p2p_name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v1, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v2, "bt_mac"

    invoke-virtual {v1, v2, v3}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "_freelink"

    const-string v2, "_presence._tcp"

    .line 123
    invoke-static {v1, v2, v0}, Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v3, Lcom/igrs/p2p/P2pServiceManager$2;

    invoke-direct {v3, p0}, Lcom/igrs/p2p/P2pServiceManager$2;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->addLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public startUpnpService()V
    .locals 4

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "igrs"

    .line 87
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "00001104-0000-1000-8000-12805F9B34FB"

    const-string v2, "freelink"

    .line 88
    invoke-static {v1, v2, v0}, Landroid/net/wifi/p2p/nsd/WifiP2pUpnpServiceInfo;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/net/wifi/p2p/nsd/WifiP2pUpnpServiceInfo;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/igrs/p2p/P2pServiceManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/igrs/p2p/P2pServiceManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v3, Lcom/igrs/p2p/P2pServiceManager$1;

    invoke-direct {v3, p0}, Lcom/igrs/p2p/P2pServiceManager$1;-><init>(Lcom/igrs/p2p/P2pServiceManager;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->addLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method
