.class Lcom/igrs/freelink/view/StateView$1;
.super Ljava/lang/Object;
.source "StateView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/view/StateView;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/view/StateView;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$1;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 109
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getBtDevMac()Ljava/lang/String;

    move-result-object p1

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StateView setStateView->  mac:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 111
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$1;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 112
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$1;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
