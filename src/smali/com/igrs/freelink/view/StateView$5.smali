.class Lcom/igrs/freelink/view/StateView$5;
.super Ljava/lang/Object;
.source "StateView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/view/StateView;->checkState()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/view/StateView;

.field final synthetic val$mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView;Landroid/net/wifi/WifiManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$5;->this$0:Lcom/igrs/freelink/view/StateView;

    iput-object p2, p0, Lcom/igrs/freelink/view/StateView$5;->val$mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 246
    new-instance p1, Lcom/igrs/freelink/view/StateView$5$1;

    invoke-direct {p1, p0}, Lcom/igrs/freelink/view/StateView$5$1;-><init>(Lcom/igrs/freelink/view/StateView$5;)V

    .line 257
    invoke-virtual {p1}, Lcom/igrs/freelink/view/StateView$5$1;->start()V

    return-void
.end method
