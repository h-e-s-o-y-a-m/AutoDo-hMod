.class Lcom/igrs/freelink/view/StateView$6;
.super Ljava/lang/Object;
.source "StateView.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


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


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .locals 4

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StateView onServiceConnected --A2DP---getProfileProxy:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " proxy:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Landroid/bluetooth/BluetoothProfile;->getConnectedDevices()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 271
    check-cast p2, Landroid/bluetooth/BluetoothA2dp;

    .line 272
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothA2dp;->getConnectedDevices()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x4

    if-eqz p1, :cond_1

    .line 273
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 274
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    iput-object p1, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 275
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "StateView onServiceConnected  A2DP getConnectDevice mDevices="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 276
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getDeviceByA2dp(Landroid/bluetooth/BluetoothDevice;)Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 278
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0f00f2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    const v3, 0x7f0700e4

    invoke-static {v0, v3, v2, p1}, Lcom/igrs/freelink/view/StateView;->access$100(Lcom/igrs/freelink/view/StateView;ILjava/lang/String;Ljava/lang/String;)V

    .line 279
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$200(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$300(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p2

    iget-object p2, p2, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p2}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0f00db

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p2}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0f0113

    :goto_0
    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$300(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 286
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0f00f5

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v1}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0f00dc

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0700e6

    invoke-static {p1, v2, v0, v1}, Lcom/igrs/freelink/view/StateView;->access$100(Lcom/igrs/freelink/view/StateView;ILjava/lang/String;Ljava/lang/String;)V

    .line 287
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$6;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$200(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public onServiceDisconnected(I)V
    .locals 0

    return-void
.end method
