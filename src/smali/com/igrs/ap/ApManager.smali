.class public Lcom/igrs/ap/ApManager;
.super Ljava/lang/Object;
.source "ApManager.java"


# static fields
.field private static instance:Lcom/igrs/ap/ApManager;


# instance fields
.field private cm:Landroid/net/ConnectivityManager;

.field private count:I

.field private final handler:Landroid/os/Handler;

.field private mContext:Landroid/content/Context;

.field private final networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private networkId:I

.field private ssid:Ljava/lang/String;

.field private wifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance v0, Lcom/igrs/ap/ApManager$1;

    invoke-direct {v0, p0}, Lcom/igrs/ap/ApManager$1;-><init>(Lcom/igrs/ap/ApManager;)V

    iput-object v0, p0, Lcom/igrs/ap/ApManager;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    const/4 v0, 0x0

    .line 178
    iput v0, p0, Lcom/igrs/ap/ApManager;->count:I

    .line 179
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/ap/ApManager$2;

    invoke-direct {v1, p0}, Lcom/igrs/ap/ApManager$2;-><init>(Lcom/igrs/ap/ApManager;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/ap/ApManager;->handler:Landroid/os/Handler;

    .line 47
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/ap/ApManager;)Landroid/net/ConnectivityManager;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/igrs/ap/ApManager;->cm:Landroid/net/ConnectivityManager;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/ap/ApManager;)Landroid/content/Context;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/ap/ApManager;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/ap/ApManager;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/igrs/ap/ApManager;->count:I

    return p0
.end method

.method static synthetic access$302(Lcom/igrs/ap/ApManager;I)I
    .locals 0

    .line 29
    iput p1, p0, Lcom/igrs/ap/ApManager;->count:I

    return p1
.end method

.method static synthetic access$308(Lcom/igrs/ap/ApManager;)I
    .locals 2

    .line 29
    iget v0, p0, Lcom/igrs/ap/ApManager;->count:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/ap/ApManager;->count:I

    return v0
.end method

.method static synthetic access$400(Lcom/igrs/ap/ApManager;)Landroid/os/Handler;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/igrs/ap/ApManager;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static getInstance()Lcom/igrs/ap/ApManager;
    .locals 2

    .line 38
    const-class v0, Lcom/igrs/ap/ApManager;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Lcom/igrs/ap/ApManager;->instance:Lcom/igrs/ap/ApManager;

    if-nez v1, :cond_0

    .line 40
    new-instance v1, Lcom/igrs/ap/ApManager;

    invoke-direct {v1}, Lcom/igrs/ap/ApManager;-><init>()V

    sput-object v1, Lcom/igrs/ap/ApManager;->instance:Lcom/igrs/ap/ApManager;

    .line 42
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    sget-object v0, Lcom/igrs/ap/ApManager;->instance:Lcom/igrs/ap/ApManager;

    return-object v0

    :catchall_0
    move-exception v1

    .line 42
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public connect()V
    .locals 7

    .line 57
    sget-object v0, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    sget-object v0, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    sget-object v0, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    .line 61
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-static {v2}, Lcom/igrs/util/Common;->getMD5Str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    const/16 v4, 0x10

    .line 63
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v3, 0x0

    .line 64
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_3

    .line 65
    aget-byte v4, v2, v3

    const/16 v5, 0x30

    if-lt v4, v5, :cond_1

    const/16 v6, 0x39

    if-le v4, v6, :cond_2

    .line 67
    :cond_1
    rem-int/lit8 v4, v4, 0xa

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 71
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ApManager btMac="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 72
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    const-string v2, "DIRECT-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ApManager ssid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-string v2, ":"

    .line 74
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ApManager pwdKey="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 76
    iget-object v1, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/igrs/util/NetWorkUtil;->getSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ApManager ssssid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 78
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ApManager ap old ssid:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 80
    iget-object v2, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 82
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 83
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object v0

    .line 84
    iget v0, v0, Landroid/net/DhcpInfo;->gateway:I

    invoke-static {v0}, Lcom/igrs/util/NetWorkUtil;->intToInetAddress(I)Ljava/lang/String;

    move-result-object v0

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ap ssid = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 86
    iget-object v1, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    sput-object v1, Lcom/igrs/util/RuntimeInfo;->apSsid:Ljava/lang/String;

    .line 87
    sput-object v0, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    .line 88
    new-instance v1, Lcom/igrs/event/ApEvent;

    const/16 v2, 0x2761

    sget-object v3, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-direct {v1, v2, v0, v3}, Lcom/igrs/event/ApEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const-string v1, "ApManager"

    const-string v2, "\u8fde\u63a5ap\u4e2d"

    .line 109
    invoke-static {v1, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    iget-object v1, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    const-string v3, "WPA"

    invoke-static {v1, v2, v0, v3}, Lcom/igrs/util/BaseUtil;->connectWifi(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 111
    iget-object v1, p0, Lcom/igrs/ap/ApManager;->cm:Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lcom/igrs/ap/ApManager;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 115
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ap result:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public disconnect()V
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->wifiManager:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_1

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ApManager wifiManager is null "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/ap/ApManager;->wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",networkId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/ap/ApManager;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",ssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 210
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/igrs/ap/ApManager;->ssid:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/igrs/util/BaseUtil;->removeWifiBySsid(Landroid/content/Context;Ljava/lang/String;)V

    .line 211
    iput v2, p0, Lcom/igrs/ap/ApManager;->count:I

    .line 212
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 213
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 215
    :try_start_0
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->cm:Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 216
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->bindProcessToNetwork(Landroid/net/Network;)Z

    .line 217
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->cm:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/igrs/ap/ApManager;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public init()V
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/igrs/ap/ApManager;->cm:Landroid/net/ConnectivityManager;

    .line 52
    iget-object v0, p0, Lcom/igrs/ap/ApManager;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/igrs/ap/ApManager;->wifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method
