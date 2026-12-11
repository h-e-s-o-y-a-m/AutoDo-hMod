.class Lcom/igrs/freelink/view/StateView$5$1;
.super Ljava/lang/Thread;
.source "StateView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/view/StateView$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/view/StateView$5;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView$5;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$5$1;->this$1:Lcom/igrs/freelink/view/StateView$5;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 249
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 250
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$5$1;->this$1:Lcom/igrs/freelink/view/StateView$5;

    iget-object v0, v0, Lcom/igrs/freelink/view/StateView$5;->val$mWifiManager:Landroid/net/wifi/WifiManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v0

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StateView setWifiEnabled ->result:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-nez v0, :cond_0

    .line 253
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.panel.action.WIFI"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 254
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView$5$1;->this$1:Lcom/igrs/freelink/view/StateView$5;

    iget-object v1, v1, Lcom/igrs/freelink/view/StateView$5;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v1}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const/16 v2, 0x4d2

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method
