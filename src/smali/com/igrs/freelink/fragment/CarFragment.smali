.class public Lcom/igrs/freelink/fragment/CarFragment;
.super Landroidx/fragment/app/Fragment;
.source "CarFragment.java"


# instance fields
.field private binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

.field private handler:Landroid/os/Handler;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 91
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/fragment/CarFragment$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/fragment/CarFragment$1;-><init>(Lcom/igrs/freelink/fragment/CarFragment;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/CarFragment;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/fragment/CarFragment;)Lcom/igrs/freelink/databinding/FragmentCarBinding;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    return-object p0
.end method

.method public static newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/CarFragment;
    .locals 3

    .line 46
    new-instance v0, Lcom/igrs/freelink/fragment/CarFragment;

    invoke-direct {v0}, Lcom/igrs/freelink/fragment/CarFragment;-><init>()V

    .line 47
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "HOME"

    .line 48
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/CarFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    .locals 2

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceModel CarModel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/igrs/freelink/carenum/CarModel;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 114
    sget-object v0, Lcom/igrs/freelink/fragment/CarFragment$2;->$SwitchMap$com$igrs$freelink$carenum$CarModel:[I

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

    .line 132
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 128
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 129
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700ac

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 124
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 125
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700bc

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 120
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 121
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700d0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 116
    :cond_3
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 117
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutCarInfo:Landroid/widget/ImageView;

    const v0, 0x7f0700ce

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$com-igrs-freelink-fragment-CarFragment(Landroid/view/View;)V
    .locals 4

    .line 69
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvRefresh:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0f0116

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/CarFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 71
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->ivRefresh:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/igrs/freelink/util/AnimationUtils;->loadingAnim(Landroid/view/View;I)V

    .line 72
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/CarFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f07007c

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 73
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x320

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 74
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 76
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/CarFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/ReportActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/CarFragment;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public declared-synchronized onCmdEventBus(Lcom/igrs/event/CmdEvent;)V
    .locals 7
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "CarFragment  gear_show="

    const-string v1, "CarFragment cmd 0xff 1111-->:"

    const-string v2, "CarFragment cmd 0xff -->e:"

    monitor-enter p0

    .line 139
    :try_start_0
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    iget-object v5, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "cmd"

    .line 142
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xf11

    if-ne v4, v5, :cond_a

    .line 144
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v4

    invoke-virtual {v3, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/igrs/util/ConfigUtil;->setFX11CarData(Ljava/lang/String;)V

    .line 145
    iget-object v3, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v3, v3, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 146
    invoke-static {}, Lcom/igrs/util/Common;->getSysDate()Ljava/lang/String;

    move-result-object v3

    .line 147
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "---"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 148
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object p1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    const-class v5, Lcom/igrs/freelink/entity/CarInfo;

    invoke-virtual {v1, p1, v5}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/entity/CarInfo;

    if-eqz p1, :cond_a

    .line 150
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTime:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvEnduranceMileage:Landroidx/appcompat/widget/AppCompatTextView;

    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->endurance_mileage:F

    const/4 v5, 0x0

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_0

    const-string v3, "--"

    goto :goto_0

    :cond_0
    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->endurance_mileage:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvRemainL:Landroidx/appcompat/widget/AppCompatTextView;

    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->fuel_percentage:F

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_1

    const-string v3, "--"

    goto :goto_1

    :cond_1
    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->fuel_percentage:F

    float-to-int v3, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvAverageOil:Landroidx/appcompat/widget/AppCompatTextView;

    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->avg_consume100:F

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_2

    const-string v3, "--"

    goto :goto_2

    :cond_2
    iget v3, p1, Lcom/igrs/freelink/entity/CarInfo;->avg_consume100:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvGear:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    const-string v6, "UNKNOWN"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "--"

    goto :goto_3

    :cond_3
    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    :goto_3
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireLeftFront:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    aget v3, v3, v4

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_4

    const-string v3, "--"

    goto :goto_4

    :cond_4
    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    aget v3, v3, v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_4
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireRightFront:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    const/4 v6, 0x1

    aget v3, v3, v6

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_5

    const-string v3, "--"

    goto :goto_5

    :cond_5
    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    aget v3, v3, v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_5
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireLeftAfter:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    const/4 v6, 0x2

    aget v3, v3, v6

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_6

    const-string v3, "--"

    goto :goto_6

    :cond_6
    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    aget v3, v3, v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_6
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireRightAfter:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    const/4 v6, 0x3

    aget v3, v3, v6

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_7

    const-string v3, "--"

    goto :goto_7

    :cond_7
    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    aget v3, v3, v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    :goto_7
    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireLeftAfterKpa:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_TIRE_PRESSURE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireRightAfterKpa:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_TIRE_PRESSURE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireLeftFrontKpa:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_TIRE_PRESSURE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTireRightFrontKpa:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_TIRE_PRESSURE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvMileKm:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_DRIVEN_DISTANCE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvAverageOilL:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/CarInfo;->UNIT_AVG_FUEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 166
    iget-object v0, p1, Lcom/igrs/freelink/entity/CarInfo;->ignition_show:Ljava/lang/String;

    const-string v1, "DRIVING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object p1, p1, Lcom/igrs/freelink/entity/CarInfo;->ignition_show:Ljava/lang/String;

    const-string v0, "START"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    :cond_8
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 167
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvRefresh:Landroidx/appcompat/widget/AppCompatTextView;

    const v0, 0x7f0f0116

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/CarFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->ivRefresh:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_8

    .line 170
    :cond_9
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvRefresh:Landroidx/appcompat/widget/AppCompatTextView;

    const v0, 0x7f0f0118

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/CarFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->ivRefresh:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    :catch_0
    move-exception p1

    .line 176
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 177
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 180
    :cond_a
    :goto_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b0043

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 57
    invoke-static {p1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iput-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    .line 58
    invoke-virtual {p1}, Lcom/igrs/freelink/databinding/FragmentCarBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 205
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 206
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 207
    iget-object v0, p0, Lcom/igrs/freelink/fragment/CarFragment;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 208
    iget-object v0, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {v0}, Lcom/igrs/freelink/databinding/FragmentCarBinding;->unbind()V

    .line 210
    iput-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 106
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 107
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    const-string v1, "{\"cmd\":0xf11}"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 108
    invoke-static {}, Lcom/igrs/util/Common;->getSysDate()Ljava/lang/String;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTime:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized onSystemEventBus(Lcom/igrs/freelink/event/SystemEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "CarFragment->onTcpEventBus->event code:"

    monitor-enter p0

    .line 184
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 186
    iget p1, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 187
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvRefresh:Landroidx/appcompat/widget/AppCompatTextView;

    const v0, 0x7f0f0118

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/CarFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->ivRefresh:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onTcpEventBus(Lcom/igrs/event/TcpEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "TcpEvent->"

    monitor-enter p0

    .line 194
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 195
    iget v1, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v2, 0x2761

    if-ne v1, v2, :cond_0

    .line 196
    iget-object v1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    if-eqz v1, :cond_0

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "----event.Cmd_0.DeviceModel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object v1, v1, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 198
    iget-object p1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object p1, p1, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/CarFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 63
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 64
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 65
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 66
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/CarFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 67
    iget-object p2, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p2, p2, Lcom/igrs/freelink/databinding/FragmentCarBinding;->tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p2, p1}, Landroidx/appcompat/widget/AppCompatTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment;->binding:Lcom/igrs/freelink/databinding/FragmentCarBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/igrs/freelink/fragment/CarFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/CarFragment$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/fragment/CarFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getCarModel()Ljava/lang/String;

    move-result-object p1

    .line 80
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "DeviceModel carModelName="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 81
    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/CarFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V

    .line 82
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getFX11CarData()Ljava/lang/String;

    move-result-object p1

    .line 83
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 84
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    const-class v0, Lcom/igrs/event/CmdEvent;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/event/CmdEvent;

    if-eqz p1, :cond_0

    .line 86
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/CarFragment;->onCmdEventBus(Lcom/igrs/event/CmdEvent;)V

    :cond_0
    return-void
.end method
