.class Lcom/igrs/freelink/service/DiscoverService$1;
.super Landroid/content/BroadcastReceiver;
.source "DiscoverService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/DiscoverService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/DiscoverService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/DiscoverService;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$1;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 164
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xa

    if-eq p1, p2, :cond_1

    const/16 p2, 0xc

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$1;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    const-string p2, "power"

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/service/DiscoverService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 169
    invoke-virtual {p1}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result p1

    .line 170
    iget-object p2, p0, Lcom/igrs/freelink/service/DiscoverService$1;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-virtual {p2, v0, p1}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    goto :goto_0

    :cond_1
    const-string p1, "AdService onReceive---------\u84dd\u7259\u5df2\u7ecf\u5173\u95ed"

    .line 173
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 174
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$1;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-virtual {p1}, Lcom/igrs/freelink/service/DiscoverService;->stopScan()V

    :cond_2
    :goto_0
    return-void
.end method
