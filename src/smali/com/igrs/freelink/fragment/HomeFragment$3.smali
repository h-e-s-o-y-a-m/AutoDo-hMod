.class Lcom/igrs/freelink/fragment/HomeFragment$3;
.super Landroid/os/Handler;
.source "HomeFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/fragment/HomeFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;Landroid/os/Looper;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$3;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 429
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 431
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string p1, ""

    .line 432
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    .line 433
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment$3;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f0f0110

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Lcom/igrs/freelink/util/IgrsToast;->showToast_error(Landroid/app/Application;Ljava/lang/String;I)V

    .line 435
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$3;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->access$200(Lcom/igrs/freelink/fragment/HomeFragment;Z)V

    .line 436
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p1

    iget p1, p1, Lcom/igrs/event/Cmd_0;->activeState:I

    if-nez p1, :cond_1

    .line 437
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 438
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 439
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$3;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$300(Lcom/igrs/freelink/fragment/HomeFragment;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    return-void
.end method
