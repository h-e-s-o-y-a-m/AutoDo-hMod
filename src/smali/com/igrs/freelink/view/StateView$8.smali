.class Lcom/igrs/freelink/view/StateView$8;
.super Landroid/content/BroadcastReceiver;
.source "StateView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/view/StateView;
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

    .line 324
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$8;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 327
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StateView onReceive->action:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " intent:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 329
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$8;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-virtual {p1}, Lcom/igrs/freelink/view/StateView;->checkState()Z

    return-void
.end method
