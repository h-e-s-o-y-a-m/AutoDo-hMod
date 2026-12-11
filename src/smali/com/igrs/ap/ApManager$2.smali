.class Lcom/igrs/ap/ApManager$2;
.super Ljava/lang/Object;
.source "ApManager.java"

# interfaces
.implements Landroid/os/Handler$Callback;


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

    .line 179
    iput-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    .line 182
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 183
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$100(Lcom/igrs/ap/ApManager;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/util/NetWorkUtil;->getWifiServerIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 185
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$300(Lcom/igrs/ap/ApManager;)I

    move-result p1

    const/4 v1, 0x5

    if-le p1, v1, :cond_0

    .line 186
    new-instance p1, Lcom/igrs/event/ApEvent;

    const-string v1, ""

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    const/16 v3, 0x2763

    invoke-direct {p1, v3, v1, v2}, Lcom/igrs/event/ApEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 188
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1, v0}, Lcom/igrs/ap/ApManager;->access$302(Lcom/igrs/ap/ApManager;I)I

    .line 189
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$400(Lcom/igrs/ap/ApManager;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    return v0

    .line 192
    :cond_0
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$308(Lcom/igrs/ap/ApManager;)I

    .line 193
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$400(Lcom/igrs/ap/ApManager;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 195
    :cond_1
    iget-object v1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {v1}, Lcom/igrs/ap/ApManager;->access$200(Lcom/igrs/ap/ApManager;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/igrs/util/RuntimeInfo;->apSsid:Ljava/lang/String;

    .line 196
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    .line 197
    new-instance v1, Lcom/igrs/event/ApEvent;

    const/16 v2, 0x2761

    sget-object v3, Lcom/igrs/util/RuntimeInfo;->btMac:Ljava/lang/String;

    invoke-direct {v1, v2, p1, v3}, Lcom/igrs/event/ApEvent;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 199
    iget-object p1, p0, Lcom/igrs/ap/ApManager$2;->this$0:Lcom/igrs/ap/ApManager;

    invoke-static {p1}, Lcom/igrs/ap/ApManager;->access$400(Lcom/igrs/ap/ApManager;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    :goto_0
    return v0
.end method
