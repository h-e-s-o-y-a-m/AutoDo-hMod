.class Lcom/igrs/ap/ApManager$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ApManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/ap/ApManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/ap/ApManager;


# direct methods
.method constructor <init>(Lcom/igrs/ap/ApManager;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 3

    .line 124
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 125
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$000(Lcom/igrs/ap/ApManager;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->bindProcessToNetwork(Landroid/net/Network;)Z

    .line 126
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$000(Lcom/igrs/ap/ApManager;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object p1

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ApManager networkInfo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 143
    iget-object p1, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$100(Lcom/igrs/ap/ApManager;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 144
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$100(Lcom/igrs/ap/ApManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/util/NetWorkUtil;->getSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ApManager \u5df2\u8fde\u63a5\u7684 ssid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\u5e94\u8be5\u8fde\u63a5\u7684ssid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v2}, Lcom/igrs/ap/ApManager;->access$200(Lcom/igrs/ap/ApManager;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 146
    iget-object v1, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v1}, Lcom/igrs/ap/ApManager;->access$200(Lcom/igrs/ap/ApManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p1

    .line 148
    iget p1, p1, Landroid/net/DhcpInfo;->gateway:I

    invoke-static {p1}, Lcom/igrs/util/NetWorkUtil;->intToInetAddress(I)Ljava/lang/String;

    move-result-object p1

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ApManager line 44="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v0, "0.0.0.0"

    .line 150
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$200(Lcom/igrs/ap/ApManager;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/igrs/util/RuntimeInfo;->apSsid:Ljava/lang/String;

    .line 152
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    .line 153
    new-instance v0, Lcom/igrs/event/ApEvent;

    const/16 v1, 0x2761

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-direct {v0, v1, p1, v2}, Lcom/igrs/event/ApEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0

    .line 172
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    const-string p1, "ApManager onLost \u7f51\u7edc\u8fde\u63a5\u65ad\u5f00"

    .line 173
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onUnavailable()V
    .locals 4

    .line 161
    invoke-super {p0}, Landroid/net/ConnectivityManager$NetworkCallback;->onUnavailable()V

    const-string v0, "ApManager onUnavailable \u7f51\u7edc\u8fde\u63a5\u65ad\u5f00"

    .line 162
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$000(Lcom/igrs/ap/ApManager;)Landroid/net/ConnectivityManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->bindProcessToNetwork(Landroid/net/Network;)Z

    .line 164
    iget-object v0, p0, Lcom/igrs/ap/ApManager$1;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v0}, Lcom/igrs/ap/ApManager;->access$000(Lcom/igrs/ap/ApManager;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const-string v0, ""

    .line 165
    sput-object v0, Lcom/igrs/util/RuntimeInfo;->apSsid:Ljava/lang/String;

    .line 166
    new-instance v1, Lcom/igrs/event/ApEvent;

    const/16 v2, 0x2763

    sget-object v3, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-direct {v1, v2, v0, v3}, Lcom/igrs/event/ApEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    return-void
.end method
