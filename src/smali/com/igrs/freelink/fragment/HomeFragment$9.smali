.class Lcom/igrs/freelink/fragment/HomeFragment$9;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;)V
    .locals 0

    .line 649
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$9;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 652
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 653
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$9;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    iget-object p1, p1, Lcom/igrs/freelink/fragment/HomeFragment;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x320

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 656
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    if-nez p1, :cond_0

    return-void

    .line 659
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$9;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$400(Lcom/igrs/freelink/fragment/HomeFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StateView onClick-> RuntimeInfo.ser_p2p_mac:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Current_device:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isScreenRecord:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 662
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    const/4 p1, 0x1

    .line 663
    sput-boolean p1, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 664
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    goto :goto_0

    .line 669
    :cond_1
    sget-boolean p1, Lcom/igrs/util/RuntimeInfo;->ap_enabled:Z

    if-eqz p1, :cond_2

    .line 670
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$9;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$700(Lcom/igrs/freelink/fragment/HomeFragment;)V

    return-void

    .line 673
    :cond_2
    sget-boolean p1, Lcom/igrs/util/Common;->isScreenCaptureColseDialog:Z

    if-eqz p1, :cond_3

    .line 674
    sput-boolean v0, Lcom/igrs/util/Common;->isScreenCaptureColseDialog:Z

    .line 677
    :cond_3
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    .line 678
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->onCheckA2Dp()V

    :goto_0
    return-void
.end method
