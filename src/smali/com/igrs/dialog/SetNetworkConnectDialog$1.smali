.class Lcom/igrs/dialog/SetNetworkConnectDialog$1;
.super Ljava/lang/Object;
.source "SetNetworkConnectDialog.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/dialog/SetNetworkConnectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/SetNetworkConnectDialog;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/SetNetworkConnectDialog;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog$1;->this$0:Lcom/igrs/dialog/SetNetworkConnectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 89
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 90
    iget-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog$1;->this$0:Lcom/igrs/dialog/SetNetworkConnectDialog;

    invoke-static {p1}, Lcom/igrs/dialog/SetNetworkConnectDialog;->access$000(Lcom/igrs/dialog/SetNetworkConnectDialog;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 92
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {}, Lcom/igrs/ap/ApManager;->getInstance()Lcom/igrs/ap/ApManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/ap/ApManager;->disconnect()V

    .line 96
    :goto_0
    iget-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog$1;->this$0:Lcom/igrs/dialog/SetNetworkConnectDialog;

    invoke-static {p1}, Lcom/igrs/dialog/SetNetworkConnectDialog;->access$100(Lcom/igrs/dialog/SetNetworkConnectDialog;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    return v0
.end method
