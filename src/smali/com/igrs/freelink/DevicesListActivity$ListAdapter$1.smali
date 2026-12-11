.class Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;
.super Ljava/lang/Object;
.source "DevicesListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

.field private time:J

.field final synthetic val$device:Lcom/igrs/freelink/entity/Device;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;Lcom/igrs/freelink/entity/Device;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->this$1:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    iput-object p2, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 p1, 0x0

    .line 210
    iput-wide p1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->time:J

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 214
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->time:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    return-void

    .line 217
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->time:J

    .line 219
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "DevicesListActivity  OnClickListener--device:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v0, v0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v0, v0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " mac:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v0, v0, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " id:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-wide v0, v0, Lcom/igrs/freelink/entity/Device;->id:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 223
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    iget-object v1, v1, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    iput-object v0, p1, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 224
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    .line 225
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/event/ConnectStateEvent;

    iget-object v1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->val$device:Lcom/igrs/freelink/entity/Device;

    const-string v2, "BaseService->onStartCommand:"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x65

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/event/ConnectStateEvent;-><init>(ILcom/igrs/freelink/entity/Device;[Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    .line 228
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;->this$1:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    iget-object p1, p1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/DevicesListActivity;->finish()V

    return-void
.end method
