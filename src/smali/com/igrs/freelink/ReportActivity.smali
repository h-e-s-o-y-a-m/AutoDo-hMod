.class public Lcom/igrs/freelink/ReportActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ReportActivity.java"


# instance fields
.field private binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

.field private carInfo:Lcom/igrs/freelink/entity/CarInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private ms2HM(I)Ljava/lang/String;
    .locals 4

    .line 87
    div-int/lit16 p1, p1, 0x3e8

    .line 88
    div-int/lit16 v0, p1, 0xe10

    .line 89
    rem-int/lit16 p1, p1, 0xe10

    div-int/lit8 p1, p1, 0x3c

    .line 90
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    const/16 v3, 0xa

    if-ge v0, v3, :cond_0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 94
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    if-ge p1, v3, :cond_1

    .line 96
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    .locals 2

    .line 104
    sget-object v0, Lcom/igrs/freelink/ReportActivity$2;->$SwitchMap$com$igrs$freelink$carenum$CarModel:[I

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

    .line 122
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    goto :goto_0

    .line 118
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 119
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    const v0, 0x7f0700b9

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 114
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 115
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    const v0, 0x7f0700bd

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 110
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 111
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    const v0, 0x7f0700d1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 106
    :cond_3
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 107
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    const v0, 0x7f0700cf

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-igrs-freelink-ReportActivity(Landroid/view/View;)V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/igrs/freelink/ReportActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-igrs-freelink-ReportActivity(Landroid/view/View;)V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/igrs/freelink/ReportActivity;->finish()V

    return-void
.end method

.method public declared-synchronized onCmdEventBus(Lcom/igrs/event/CmdEvent;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    monitor-enter p0

    .line 143
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 151
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 153
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 34
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0022

    .line 35
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/ReportActivity;->setContentView(I)V

    .line 36
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    .line 37
    invoke-virtual {p0}, Lcom/igrs/freelink/ReportActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/ReportActivity$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/ReportActivity$1;-><init>(Lcom/igrs/freelink/ReportActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 50
    invoke-static {p0, p1}, Landroidx/databinding/DataBindingUtil;->setContentView(Landroid/app/Activity;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iput-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    .line 51
    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 52
    invoke-static {p0}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 53
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {v0}, Landroidx/appcompat/widget/LinearLayoutCompat;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 54
    invoke-static {p0}, Lcom/igrs/util/Common;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 55
    iget-object v1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/LinearLayoutCompat;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->btnBack:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v0, Lcom/igrs/freelink/ReportActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/ReportActivity$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/ReportActivity;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->btnBack:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v0, Lcom/igrs/freelink/ReportActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/ReportActivity$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/freelink/ReportActivity;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getCarModel()Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/ReportActivity;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V

    .line 63
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getFX11CarData()Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/igrs/event/CmdEvent;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/event/CmdEvent;

    if-eqz p1, :cond_0

    .line 67
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object v2, p1, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    const-class v3, Lcom/igrs/freelink/entity/CarInfo;

    invoke-virtual {v1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/igrs/freelink/entity/CarInfo;

    iput-object v1, v0, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    .line 68
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/ReportActivity;->onCmdEventBus(Lcom/igrs/event/CmdEvent;)V

    .line 71
    :cond_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iput-object p1, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    if-eqz p1, :cond_6

    .line 73
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvMile:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->current_mileage:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const-string v2, "--"

    if-gtz v0, :cond_1

    move-object v0, v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->current_mileage:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvMileUnits:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget-object v0, v0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_DRIVEN_DISTANCE:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvElapsedTime:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->current_time:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    move-object v0, v2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->current_time:F

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v0, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/igrs/freelink/ReportActivity;->ms2HM(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvElapsedTimeUnits:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget-object v0, v0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_AVG_FUEL:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, ""

    goto :goto_2

    :cond_3
    const-string v0, "h"

    :goto_2
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageOilP:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->avgOil:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_4

    move-object v0, v2

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->avgOil:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageOilPUnits:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget-object v0, v0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_AVG_FUEL:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageSpeed:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->avgSpeed:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_5

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget v0, v0, Lcom/igrs/freelink/entity/CarInfo;->avgSpeed:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object p1, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageSpeedUnits:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->carInfo:Lcom/igrs/freelink/entity/CarInfo;

    iget-object v0, v0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_SPEED:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    :cond_6
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 157
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 158
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 159
    iget-object v0, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0}, Lcom/igrs/freelink/databinding/ActivityReportBinding;->unbind()V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/igrs/freelink/ReportActivity;->binding:Lcom/igrs/freelink/databinding/ActivityReportBinding;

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

    .line 129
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

    .line 130
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 131
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2761

    if-ne v0, v1, :cond_0

    .line 132
    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    if-eqz v0, :cond_0

    .line 133
    iget-object p1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object p1, p1, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    invoke-static {p1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/igrs/freelink/ReportActivity;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
