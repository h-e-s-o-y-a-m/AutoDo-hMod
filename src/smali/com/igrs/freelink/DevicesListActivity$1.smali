.class Lcom/igrs/freelink/DevicesListActivity$1;
.super Ljava/lang/Object;
.source "DevicesListActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/DevicesListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/DevicesListActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/DevicesListActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$1;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 59
    check-cast p2, Lcom/igrs/freelink/service/DiscoverService$BondBinder;

    .line 60
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$1;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-virtual {p2}, Lcom/igrs/freelink/service/DiscoverService$BondBinder;->getService()Lcom/igrs/freelink/service/DiscoverService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/freelink/DevicesListActivity;->access$002(Lcom/igrs/freelink/DevicesListActivity;Lcom/igrs/freelink/service/DiscoverService;)Lcom/igrs/freelink/service/DiscoverService;

    .line 61
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$1;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-static {p1}, Lcom/igrs/freelink/DevicesListActivity;->access$000(Lcom/igrs/freelink/DevicesListActivity;)Lcom/igrs/freelink/service/DiscoverService;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p2}, Lcom/igrs/freelink/service/DiscoverService;->startScan(ZZ)Z

    const-string p1, "MainActivity ActivityA onServiceConnected"

    .line 62
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const-string p1, "MainActivity ActivityA onServiceDisconnected"

    .line 67
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
