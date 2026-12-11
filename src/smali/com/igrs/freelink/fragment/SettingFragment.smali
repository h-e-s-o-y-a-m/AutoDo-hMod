.class public Lcom/igrs/freelink/fragment/SettingFragment;
.super Landroidx/fragment/app/Fragment;
.source "SettingFragment.java"


# instance fields
.field private binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/SettingFragment;
    .locals 3

    .line 42
    new-instance v0, Lcom/igrs/freelink/fragment/SettingFragment;

    invoke-direct {v0}, Lcom/igrs/freelink/fragment/SettingFragment;-><init>()V

    .line 43
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "HOME"

    .line 44
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/SettingFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    .locals 2

    .line 120
    sget-object v0, Lcom/igrs/freelink/fragment/SettingFragment$1;->$SwitchMap$com$igrs$freelink$carenum$CarModel:[I

    invoke-virtual {p1}, Lcom/igrs/freelink/carenum/CarModel;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 138
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 135
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700ac

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 130
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700bc

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 126
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 127
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700d0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 122
    :cond_3
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 123
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700ce

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$com-igrs-freelink-fragment-SettingFragment(Landroid/view/View;)V
    .locals 2

    .line 67
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/SettingFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/SettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/SettingFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$com-igrs-freelink-fragment-SettingFragment(Landroid/view/View;)V
    .locals 2

    .line 70
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/SettingFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/AboutActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/SettingFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$com-igrs-freelink-fragment-SettingFragment(Landroid/view/View;)V
    .locals 2

    .line 92
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/SettingFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x7f0f00f8

    .line 93
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/SettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    const-string v1, "file:///android_asset/HelpCenter/index.html"

    .line 94
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "size"

    const/4 v1, 0x1

    .line 95
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 92
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/SettingFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public declared-synchronized onCmdEventBus(Lcom/igrs/event/CmdEvent;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "SettingFragment  gear_show="

    const-string v1, "SettingFragment cmd 0xff 1111-->:"

    monitor-enter p0

    .line 103
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "cmd"

    .line 104
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0xf11

    if-ne v2, v3, :cond_0

    .line 106
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 107
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object p1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    const-class v2, Lcom/igrs/freelink/entity/CarInfo;

    invoke-virtual {v1, p1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/entity/CarInfo;

    if-eqz p1, :cond_0

    .line 109
    iget-object v1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvVin:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v2, p1, Lcom/igrs/freelink/entity/CarInfo;->vin:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/igrs/freelink/entity/CarInfo;->getGear()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/entity/CarInfo;->getGear(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 114
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 117
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b0045

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 53
    invoke-static {p1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iput-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    .line 54
    invoke-virtual {p1}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 157
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 158
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 159
    iget-object v0, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->unbind()V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    :cond_0
    return-void
.end method

.method public declared-synchronized onTcpEventBus(Lcom/igrs/event/TcpEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "BaseService->TcpEvent->"

    monitor-enter p0

    .line 145
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 146
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 147
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2761

    if-ne v0, v1, :cond_0

    .line 148
    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    if-eqz v0, :cond_0

    .line 149
    iget-object p1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object p1, p1, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/SettingFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 59
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 60
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 61
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 62
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/SettingFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 63
    iget-object p2, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p2, p2, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p2, p1}, Landroidx/appcompat/widget/AppCompatTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getCarModel()Ljava/lang/String;

    move-result-object p1

    .line 65
    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/SettingFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V

    .line 66
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance p2, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/fragment/SettingFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvAbout:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance p2, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/freelink/fragment/SettingFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object p1, p0, Lcom/igrs/freelink/fragment/SettingFragment;->binding:Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvFAQ:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance p2, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/SettingFragment$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/freelink/fragment/SettingFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
