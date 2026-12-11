.class public Lcom/igrs/dialog/SetNetworkConnectDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetNetworkConnectDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Landroid/os/Handler;

.field private isHot:Z

.field private onClickListener:Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;

.field private txt_cancel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 28
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    .line 86
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/dialog/SetNetworkConnectDialog$1;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/SetNetworkConnectDialog$1;-><init>(Lcom/igrs/dialog/SetNetworkConnectDialog;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->handler:Landroid/os/Handler;

    .line 29
    iput-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/dialog/SetNetworkConnectDialog;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    return p0
.end method

.method static synthetic access$100(Lcom/igrs/dialog/SetNetworkConnectDialog;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->handler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->onClickListener:Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 9

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetNetworkConnectDialog;->setCancelable(Z)V

    .line 42
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetNetworkConnectDialog;->setCanceledOnTouchOutside(Z)V

    .line 43
    iget-object v1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f0800f5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 44
    iget-object v2, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f0800eb

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 45
    iget-object v3, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v4, 0x7f080113

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 46
    iget-object v4, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v5, 0x7f080118

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 47
    iget-object v5, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v6, 0x7f080062

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 48
    iget-object v6, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v7, 0x7f080079

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 49
    iget-object v7, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->dialogView:Landroid/view/View;

    const v8, 0x7f08023c

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    iput-object v7, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->txt_cancel:Landroid/widget/TextView;

    .line 50
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v7

    invoke-virtual {v7}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v7

    iput-boolean v7, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    const/16 v8, 0x8

    if-eqz v7, :cond_0

    .line 52
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 53
    invoke-virtual {v1, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 56
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 58
    :goto_0
    new-instance v0, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v2, v1}, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetNetworkConnectDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    new-instance v0, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v2, v1}, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetNetworkConnectDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    new-instance v0, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/dialog/SetNetworkConnectDialog;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    new-instance v0, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetNetworkConnectDialog$$ExternalSyntheticLambda3;-><init>(Lcom/igrs/dialog/SetNetworkConnectDialog;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetNetworkConnectDialog(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;)V
    .locals 1

    const/4 p3, 0x0

    .line 59
    iput-boolean p3, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    const/16 v0, 0x8

    .line 60
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 61
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetNetworkConnectDialog(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;)V
    .locals 0

    const/4 p3, 0x1

    .line 64
    iput-boolean p3, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    const/4 p3, 0x0

    .line 65
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    const/16 p1, 0x8

    .line 66
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$initView$2$com-igrs-dialog-SetNetworkConnectDialog(Landroid/view/View;)V
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/igrs/dialog/SetNetworkConnectDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$initView$3$com-igrs-dialog-SetNetworkConnectDialog(Landroid/view/View;)V
    .locals 3

    .line 73
    invoke-virtual {p0}, Lcom/igrs/dialog/SetNetworkConnectDialog;->dismiss()V

    .line 74
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    iget-boolean v0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsHotWlanConnect(Z)V

    .line 75
    iget-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->onClickListener:Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 76
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 78
    iget-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->onClickListener:Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;

    iget-boolean v0, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->isHot:Z

    invoke-interface {p1, v0}, Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;->onSure(Z)V

    const-string p1, ""

    .line 79
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->apSsid:Ljava/lang/String;

    .line 80
    sput-object p1, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    .line 81
    iget-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003e

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/igrs/dialog/SetNetworkConnectDialog;->onClickListener:Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;

    return-void
.end method
