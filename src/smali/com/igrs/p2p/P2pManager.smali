.class public Lcom/igrs/p2p/P2pManager;
.super Ljava/lang/Object;
.source "P2pManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
.implements Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;


# static fields
.field private static instance:Lcom/igrs/p2p/P2pManager;


# instance fields
.field private final LOCK_FINDDEVICE:Ljava/lang/Object;

.field private channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

.field private connect_time:J

.field private discoverCount:I

.field private isConnected:Z

.field private mContext:Landroid/content/Context;

.field private manager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private p2pBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field public p2pDevice:Lcom/igrs/p2p/P2pDevice;

.field private pcDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private final peerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/p2p/WifiP2pDevice;",
            ">;"
        }
    .end annotation
.end field

.field private retryConnect:Z

.field private waitFindMe:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->pcDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->LOCK_FINDDEVICE:Ljava/lang/Object;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->peerList:Ljava/util/List;

    .line 51
    new-instance v0, Lcom/igrs/p2p/P2pManager$1;

    invoke-direct {v0, p0}, Lcom/igrs/p2p/P2pManager$1;-><init>(Lcom/igrs/p2p/P2pManager;)V

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->p2pBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const-wide/16 v0, 0x0

    .line 172
    iput-wide v0, p0, Lcom/igrs/p2p/P2pManager;->connect_time:J

    const/4 v0, 0x1

    .line 173
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pManager;->waitFindMe:Z

    const/4 v0, 0x0

    .line 174
    iput v0, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    .line 276
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    .line 277
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pManager;->isConnected:Z

    const-string v0, "P2pManager:-->\u6784\u9020"

    .line 120
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 121
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    .line 122
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.p2p.STATE_CHANGED"

    .line 123
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.p2p.PEERS_CHANGED"

    .line 124
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    .line 125
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.p2p.DISCOVERY_STATE_CHANGE"

    .line 126
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.p2p.THIS_DEVICE_CHANGED"

    .line 127
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->p2pBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/p2p/P2pManager;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/igrs/p2p/P2pManager;->waitFindMe:Z

    return p0
.end method

.method static synthetic access$002(Lcom/igrs/p2p/P2pManager;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/igrs/p2p/P2pManager;->waitFindMe:Z

    return p1
.end method

.method static synthetic access$100(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/p2p/P2pManager;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->peerList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/p2p/P2pManager;)Ljava/lang/Object;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->LOCK_FINDDEVICE:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/p2p/P2pManager;)Landroid/content/Context;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/p2p/P2pManager;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/igrs/p2p/P2pManager;->pcDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-object p0
.end method

.method static synthetic access$602(Lcom/igrs/p2p/P2pManager;Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager;->pcDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-object p1
.end method

.method static synthetic access$700(Lcom/igrs/p2p/P2pManager;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/igrs/p2p/P2pManager;->isConnected:Z

    return p0
.end method

.method static synthetic access$702(Lcom/igrs/p2p/P2pManager;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/igrs/p2p/P2pManager;->isConnected:Z

    return p1
.end method

.method static synthetic access$800(Lcom/igrs/p2p/P2pManager;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    return p0
.end method

.method static synthetic access$802(Lcom/igrs/p2p/P2pManager;I)I
    .locals 0

    .line 38
    iput p1, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    return p1
.end method

.method static synthetic access$808(Lcom/igrs/p2p/P2pManager;)I
    .locals 2

    .line 38
    iget v0, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    return v0
.end method

.method static synthetic access$900(Lcom/igrs/p2p/P2pManager;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    return p0
.end method

.method static synthetic access$902(Lcom/igrs/p2p/P2pManager;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    return p1
.end method

.method public static getInstance()Lcom/igrs/p2p/P2pManager;
    .locals 2

    .line 132
    sget-object v0, Lcom/igrs/p2p/P2pManager;->instance:Lcom/igrs/p2p/P2pManager;

    if-nez v0, :cond_1

    .line 133
    const-class v0, Lcom/igrs/p2p/P2pManager;

    monitor-enter v0

    .line 134
    :try_start_0
    sget-object v1, Lcom/igrs/p2p/P2pManager;->instance:Lcom/igrs/p2p/P2pManager;

    if-nez v1, :cond_0

    .line 135
    new-instance v1, Lcom/igrs/p2p/P2pManager;

    invoke-direct {v1}, Lcom/igrs/p2p/P2pManager;-><init>()V

    sput-object v1, Lcom/igrs/p2p/P2pManager;->instance:Lcom/igrs/p2p/P2pManager;

    .line 137
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 139
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/p2p/P2pManager;->instance:Lcom/igrs/p2p/P2pManager;

    return-object v0
.end method


# virtual methods
.method public checkCurrentP2p(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 539
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 543
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 540
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->checkCurrentP2p=false pcMac:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " thisMac:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance p2, Ljava/lang/Exception;

    const-string v0, "test"

    invoke-direct {p2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized checkP2pState()V
    .locals 3

    const-string v0, "P2pManager checkP2pState->p2pName:"

    monitor-enter p0

    .line 429
    :try_start_0
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 430
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 432
    monitor-exit p0

    return-void

    .line 435
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/igrs/util/RuntimeInfo;->p2pName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ser_p2p_mac:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 436
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_1

    const-string v0, "P2pManager------------checkP2pState----manager is null--------need init"

    .line 437
    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 438
    monitor-exit p0

    return-void

    .line 440
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$9;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pManager$9;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V

    .line 456
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2

    .line 457
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$10;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pManager$10;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestP2pState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;)V

    .line 469
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$11;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pManager$11;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestNetworkInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 476
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized connect()V
    .locals 5

    # AutoDoFix: новая сессия, счётчики повторов и поиска с нуля
    invoke-static {}, Lcom/igrs/fix/P2pFix;->onNewSession()V

    const-string v0, "P2pManager connect>----------ser_p2p_mac:"

    const-string v1, "P2pManager connect>----------ser_p2p_mac:"

    const-string v2, "P2pManager connect isHot="

    const-string v3, "P2pManager connect context="

    monitor-enter p0

    .line 177
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 178
    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 179
    monitor-exit p0

    return-void

    :cond_0
    const/4 v3, 0x0

    .line 181
    :try_start_1
    iput v3, p0, Lcom/igrs/p2p/P2pManager;->discoverCount:I

    .line 182
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v3

    .line 183
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz v3, :cond_1

    .line 185
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V

    .line 186
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 187
    invoke-static {}, Lcom/igrs/ap/ApManager;->getInstance()Lcom/igrs/ap/ApManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/ap/ApManager;->connect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 188
    monitor-exit p0

    return-void

    .line 191
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v3, v3, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/igrs/p2p/P2pManager;->checkCurrentP2p(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "==p2p_mac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v1, v1, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " break....."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 193
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/event/P2pEvent;

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    const/16 v3, 0x2761

    invoke-direct {v1, v3, v2}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 194
    monitor-exit p0

    return-void

    .line 196
    :cond_2
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \uff0cp2pDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/p2p/P2pManager;->connect_time:J

    .line 199
    new-instance v0, Lcom/igrs/p2p/P2pManager$2;

    invoke-direct {v0, p0}, Lcom/igrs/p2p/P2pManager$2;-><init>(Lcom/igrs/p2p/P2pManager;)V

    .line 242
    invoke-virtual {v0}, Lcom/igrs/p2p/P2pManager$2;->start()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 243
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public connect(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 281
    iput-boolean v0, p0, Lcom/igrs/p2p/P2pManager;->isConnected:Z

    .line 282
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "P2pManager connect>-----deviceAddress is null break;"

    .line 283
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    .line 286
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2pManager connect>-----retryConnect:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-----pc mac:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 287
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v1, :cond_1

    .line 288
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->init()Lcom/igrs/p2p/P2pManager;

    .line 290
    :cond_1
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    iget-object v2, v2, Lcom/igrs/p2p/P2pDevice;->p2p_mac:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lcom/igrs/p2p/P2pManager;->checkCurrentP2p(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 291
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/P2pEvent;

    const/16 v1, 0x2761

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    return-void

    .line 294
    :cond_2
    iget-boolean v1, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    if-nez v1, :cond_3

    const/4 v1, 0x1

    .line 295
    iput-boolean v1, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    .line 298
    :cond_3
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v1}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    .line 299
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 300
    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pConfig;->describeContents()I

    .line 301
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_4

    .line 302
    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getGroupOwnerBand()I

    .line 304
    :cond_4
    iput v0, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    .line 305
    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iput v0, v2, Landroid/net/wifi/WpsInfo;->setup:I

    .line 306
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v3, Lcom/igrs/p2p/P2pManager$4;

    invoke-direct {v3, p0, p1}, Lcom/igrs/p2p/P2pManager$4;-><init>(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public disconnect()V
    .locals 10

    const/4 v0, 0x0

    .line 379
    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->pcDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 380
    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    const/4 v1, 0x0

    .line 381
    iput-boolean v1, p0, Lcom/igrs/p2p/P2pManager;->retryConnect:Z

    .line 382
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v2, :cond_0

    .line 383
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->init()Lcom/igrs/p2p/P2pManager;

    .line 385
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V

    .line 386
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1

    .line 387
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v4, Lcom/igrs/p2p/P2pManager$6;

    invoke-direct {v4, p0}, Lcom/igrs/p2p/P2pManager$6;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v2, v3, v4}, Landroid/net/wifi/p2p/WifiP2pManager;->requestDiscoveryState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;)V

    .line 394
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "P2pManager disconnect---->"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/Exception;

    const-string v4, "test"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 395
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v4, Lcom/igrs/p2p/P2pManager$7;

    invoke-direct {v4, p0}, Lcom/igrs/p2p/P2pManager$7;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v2, v3, v4}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 406
    iget-object v2, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v4, Lcom/igrs/p2p/P2pManager$8;

    invoke-direct {v4, p0}, Lcom/igrs/p2p/P2pManager$8;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v2, v3, v4}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 418
    :try_start_0
    const-class v2, Landroid/net/wifi/p2p/WifiP2pManager;

    const-string v3, "deletePersistentGroup"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    const-class v6, Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, -0x1

    :goto_0
    const/16 v5, 0x20

    if-ge v3, v5, :cond_2

    .line 420
    iget-object v5, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    new-array v6, v4, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    aput-object v9, v6, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    aput-object v0, v6, v8

    invoke-virtual {v2, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 423
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2pManager->disconnect->e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "P2pManager"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return-void
.end method

.method public discover()V
    .locals 3

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->discover->ser_p2p_mac:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 248
    sget-object v0, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$3;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pManager$3;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public getP2pDeviceStateString(I)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const-string p1, "Unknown"

    return-object p1

    :cond_0
    const-string p1, "\u4e0d\u53ef\u7528"

    return-object p1

    :cond_1
    const-string p1, "\u53ef\u7528"

    return-object p1

    :cond_2
    const-string p1, "\u5931\u8d25"

    return-object p1

    :cond_3
    const-string p1, "\u9080\u8bf7"

    return-object p1

    :cond_4
    const-string p1, "\u5df2\u8fde\u63a5"

    return-object p1
.end method

.method public init()Lcom/igrs/p2p/P2pManager;
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v0, :cond_0

    .line 144
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "P2pManager init"

    .line 146
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    const-string v1, "wifip2p"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    .line 148
    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p0}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 149
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->checkP2pState()V

    .line 150
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object v0

    return-object v0
.end method

.method public onChannelDisconnected()V
    .locals 3

    const-string v0, "P2pManager------------------------onChannelDisconnected------------------------"

    .line 481
    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 482
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v1, :cond_0

    .line 483
    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v1, v0, v2, p0}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    :cond_0
    return-void
.end method

.method public onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 3

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->onConnectionInfoAvailable-->groupFormed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isGroupOwner:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->isGroupOwner:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 490
    iget-boolean v0, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    if-eqz v0, :cond_0

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2pManager->WIFI_P2P_CONNECTION_CHANGED_ACTION->getOwner deviceAddress:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 492
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$12;

    invoke-direct {v2, p0, p1}, Lcom/igrs/p2p/P2pManager$12;-><init>(Lcom/igrs/p2p/P2pManager;Landroid/net/wifi/p2p/WifiP2pInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 532
    iput-object p1, p0, Lcom/igrs/p2p/P2pManager;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "P2pManager onDestroy"

    .line 154
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 156
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->stopPeerDiscovery()V

    .line 157
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 158
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->p2pBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_0

    .line 159
    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 162
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 164
    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->mContext:Landroid/content/Context;

    .line 165
    iput-object v0, p0, Lcom/igrs/p2p/P2pManager;->p2pBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 166
    const-class v1, Lcom/igrs/p2p/P2pManager;

    monitor-enter v1

    .line 167
    :try_start_1
    sput-object v0, Lcom/igrs/p2p/P2pManager;->instance:Lcom/igrs/p2p/P2pManager;

    .line 168
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public requestConnectionState()V
    .locals 2

    .line 547
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, p0}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    return-void
.end method

.method public stopPeerDiscovery()V
    .locals 3

    const-string v0, "P2pManager->stopPeerDiscovery"

    .line 340
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 341
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_0

    .line 342
    invoke-virtual {p0}, Lcom/igrs/p2p/P2pManager;->init()Lcom/igrs/p2p/P2pManager;

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/igrs/p2p/P2pManager;->manager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/igrs/p2p/P2pManager;->channel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/igrs/p2p/P2pManager$5;

    invoke-direct {v2, p0}, Lcom/igrs/p2p/P2pManager$5;-><init>(Lcom/igrs/p2p/P2pManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method
