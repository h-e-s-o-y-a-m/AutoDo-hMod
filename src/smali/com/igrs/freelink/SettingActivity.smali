.class public Lcom/igrs/freelink/SettingActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingActivity.java"


# instance fields
.field private cbx_auto_unlock_check:Landroidx/appcompat/widget/AppCompatImageView;

.field private cbx_brightness:Landroidx/appcompat/widget/AppCompatImageView;

.field private cbx_monn:Landroidx/appcompat/widget/AppCompatImageView;

.field private controlTypeDialog:Lcom/igrs/dialog/SetControlTypeDialog;

.field private finishDialog:Lcom/igrs/dialog/SetFinishDialog;

.field private layout_brightness:Landroid/widget/RelativeLayout;

.field private layout_password:Landroid/widget/RelativeLayout;

.field private rlControlType:Landroid/widget/RelativeLayout;

.field private rlNetworkConnectMethod:Landroid/widget/RelativeLayout;

.field private setNetworkConnectDialog:Lcom/igrs/dialog/SetNetworkConnectDialog;

.field private tvControlType:Landroid/widget/TextView;

.field private tvIsHot:Landroid/widget/TextView;

.field private txt_update_pwd:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/igrs/freelink/SettingActivity;->tvIsHot:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/SettingActivity;)Lcom/igrs/dialog/SetFinishDialog;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/igrs/freelink/SettingActivity;->finishDialog:Lcom/igrs/dialog/SetFinishDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/igrs/freelink/SettingActivity;->tvControlType:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;)V
    .locals 2

    .line 120
    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setActivated(Z)V

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result p0

    invoke-static {p0}, Lcom/igrs/common/AppConfigure;->set_moon(Z)V

    .line 122
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance v0, Lcom/igrs/freelink/event/SystemEvent;

    const/16 v1, 0x2739

    invoke-direct {v0, v1}, Lcom/igrs/freelink/event/SystemEvent;-><init>(I)V

    invoke-virtual {p0, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 3

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setActivated(Z)V

    .line 126
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"cmd\":19,\"state\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 127
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/igrs/util/ConfigUtil;->set_brightness(Z)V

    return-void
.end method

.method private showPwdDialog()V
    .locals 2

    .line 212
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 213
    new-instance v0, Lcom/igrs/dialog/SetPwdDialog;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetPwdDialog;-><init>(Landroid/content/Context;)V

    .line 214
    new-instance v1, Lcom/igrs/freelink/SettingActivity$4;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/SettingActivity$4;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/SetPwdDialog;->setOnClickListener(Lcom/igrs/dialog/SetPwdDialog$OnClickListener;)V

    .line 227
    invoke-virtual {v0}, Lcom/igrs/dialog/SetPwdDialog;->show()V

    const v1, 0x7f0f002f

    .line 228
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/SetPwdDialog;->setCancelName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$2$com-igrs-freelink-SettingActivity(Landroid/view/View;)V
    .locals 3

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setActivated(Z)V

    .line 131
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 132
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 133
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x7f050032

    goto :goto_1

    :cond_1
    const v1, 0x7f050037

    :goto_1
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/SettingActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 135
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    const v0, 0x7f0f010f

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    goto :goto_3

    .line 138
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "asfsafasfdasdf  isChecked="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 139
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"cmd\":18,\"password\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    const-string v2, ""

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 140
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/igrs/util/ConfigUtil;->setAutoUnlock(Z)V

    :goto_3
    return-void
.end method

.method synthetic lambda$onCreate$3$com-igrs-freelink-SettingActivity(Landroid/view/View;)V
    .locals 0

    .line 144
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->setNetworkConnectDialog:Lcom/igrs/dialog/SetNetworkConnectDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/igrs/dialog/SetNetworkConnectDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 145
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->setNetworkConnectDialog:Lcom/igrs/dialog/SetNetworkConnectDialog;

    invoke-virtual {p1}, Lcom/igrs/dialog/SetNetworkConnectDialog;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$4$com-igrs-freelink-SettingActivity(Landroid/view/View;)V
    .locals 0

    .line 149
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->controlTypeDialog:Lcom/igrs/dialog/SetControlTypeDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/igrs/dialog/SetControlTypeDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 150
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->controlTypeDialog:Lcom/igrs/dialog/SetControlTypeDialog;

    invoke-virtual {p1}, Lcom/igrs/dialog/SetControlTypeDialog;->show()V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 188
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 189
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult->requestCode:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " resultCode:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 196
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f080104

    if-eq p1, v0, :cond_1

    const v0, 0x7f080248

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 203
    :cond_0
    invoke-direct {p0}, Lcom/igrs/freelink/SettingActivity;->showPwdDialog()V

    goto :goto_0

    :cond_1
    const-string p1, "onActivityResult->layout_password click:"

    .line 198
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    const p1, 0x7f0b0025

    .line 49
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->setContentView(I)V

    const p1, 0x7f0800dc

    .line 51
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/SettingActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$1;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f08021b

    .line 58
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->tvIsHot:Landroid/widget/TextView;

    const p1, 0x7f080197

    .line 59
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->rlNetworkConnectMethod:Landroid/widget/RelativeLayout;

    const p1, 0x7f080196

    .line 60
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->rlControlType:Landroid/widget/RelativeLayout;

    const p1, 0x7f080101

    .line 64
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->layout_brightness:Landroid/widget/RelativeLayout;

    const p1, 0x7f080104

    .line 65
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->layout_password:Landroid/widget/RelativeLayout;

    const p1, 0x7f080066

    .line 66
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_brightness:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f080213

    .line 67
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->tvControlType:Landroid/widget/TextView;

    const p1, 0x7f080065

    .line 68
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_auto_unlock_check:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f080067

    .line 69
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_monn:Landroidx/appcompat/widget/AppCompatImageView;

    .line 70
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_brightness:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->get_brightness()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 71
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_monn:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    const p1, 0x7f080248

    .line 72
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    .line 73
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getAutoUnlock()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 74
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result p1

    .line 75
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity;->tvIsHot:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const p1, 0x7f0f00fe

    goto :goto_1

    :cond_1
    const p1, 0x7f0f012a

    :goto_1
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getControlType()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 78
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->tvControlType:Landroid/widget/TextView;

    const v0, 0x7f0f0106

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_2

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 80
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->tvControlType:Landroid/widget/TextView;

    const v0, 0x7f0f0125

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 82
    :cond_3
    :goto_2
    new-instance p1, Lcom/igrs/dialog/SetFinishDialog;

    invoke-direct {p1, p0}, Lcom/igrs/dialog/SetFinishDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->finishDialog:Lcom/igrs/dialog/SetFinishDialog;

    .line 83
    new-instance p1, Lcom/igrs/dialog/SetControlTypeDialog;

    invoke-direct {p1, p0}, Lcom/igrs/dialog/SetControlTypeDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->controlTypeDialog:Lcom/igrs/dialog/SetControlTypeDialog;

    .line 84
    new-instance p1, Lcom/igrs/dialog/SetNetworkConnectDialog;

    invoke-direct {p1, p0}, Lcom/igrs/dialog/SetNetworkConnectDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity;->setNetworkConnectDialog:Lcom/igrs/dialog/SetNetworkConnectDialog;

    .line 85
    new-instance v0, Lcom/igrs/freelink/SettingActivity$2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$2;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/SetNetworkConnectDialog;->setOnClickListener(Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;)V

    .line 98
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->controlTypeDialog:Lcom/igrs/dialog/SetControlTypeDialog;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$3;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/SetControlTypeDialog;->setOnClickListener(Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;)V

    .line 109
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const v0, 0x7f0f0127

    if-eqz p1, :cond_4

    .line 110
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_3

    .line 113
    :cond_4
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_auto_unlock_check:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getAutoUnlock()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 115
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getAutoUnlock()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 117
    :goto_3
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->txt_update_pwd:Landroid/widget/TextView;

    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getAutoUnlock()Z

    move-result v0

    if-eqz v0, :cond_5

    const v0, 0x7f050032

    goto :goto_4

    :cond_5
    const v0, 0x7f050037

    :goto_4
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/SettingActivity;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_monn:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_brightness:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->cbx_auto_unlock_check:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->rlNetworkConnectMethod:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->rlControlType:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/SettingActivity$$ExternalSyntheticLambda4;-><init>(Lcom/igrs/freelink/SettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    sput-boolean v1, Lcom/igrs/igrsota/VersionHelper;->isTest:Z

    .line 154
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    # hmod: переключатель «Отладка подключения»
    invoke-static {p0}, Lcom/igrs/fix/DebugToggle;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 182
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 183
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized onSystemEventBus(Lcom/igrs/freelink/event/SystemEvent;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    monitor-enter p0

    .line 172
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 173
    iget p1, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity;->layout_brightness:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
