.class public Lcom/igrs/freelink/service/RuntimeInfoService;
.super Landroid/app/Service;
.source "RuntimeInfoService.java"


# instance fields
.field private displayView:Landroid/view/View;

.field frequency:Ljava/lang/String;

.field info:Ljava/lang/String;

.field private isExit:Z

.field private l_height:I

.field private l_width:I

.field random:Ljava/util/Random;

.field private txt_info:Landroid/widget/TextView;

.field private uiHandler:Landroid/os/Handler;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_width:I

    .line 38
    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_height:I

    .line 39
    iput-boolean v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->isExit:Z

    .line 99
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/service/RuntimeInfoService$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/service/RuntimeInfoService$1;-><init>(Lcom/igrs/freelink/service/RuntimeInfoService;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->uiHandler:Landroid/os/Handler;

    .line 133
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->random:Ljava/util/Random;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/service/RuntimeInfoService;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/igrs/freelink/service/RuntimeInfoService;->showInfo()V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/freelink/service/RuntimeInfoService;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->isExit:Z

    return p0
.end method

.method static synthetic access$200(Lcom/igrs/freelink/service/RuntimeInfoService;)Landroid/os/Handler;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->uiHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private showInfo()V
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->txt_info:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 138
    sget-boolean v0, Lcom/igrs/util/RuntimeInfo;->is5G:Z

    if-eqz v0, :cond_0

    const-string v0, "5G"

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/igrs/util/RuntimeInfo;->is24G:Z

    if-eqz v0, :cond_1

    const-string v0, "2.4G"

    goto :goto_0

    :cond_1
    const-string v0, "none"

    :goto_0
    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->frequency:Ljava/lang/String;

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6d4b\u8bd5\u4fe1\u606f\nWIFI:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->networkname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u7ec4\u957f:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 141
    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->isGroupOwner:Z

    if-eqz v1, :cond_2

    const-string v1, "true"

    goto :goto_1

    :cond_2
    const-string v1, "false"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u9891\u7387:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->frequency:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u4fe1\u53f7:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->info_signalLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u5e26\u5bbd:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->info_speed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Mbps\np2pIP:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 145
    invoke-static {p0}, Lcom/igrs/util/NetWorkUtil;->getP2pIPAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nwifiIP:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 146
    invoke-static {p0}, Lcom/igrs/util/NetWorkUtil;->getIPAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n-------------\nser_ip:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/igrs/util/RuntimeInfo;->ser_ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nser_port:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->ser_port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u5fc3\u8df3:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/igrs/util/RuntimeInfo;->heartbeat:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u4e22\u5305\u7387:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->lost:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%\n\u5ef6\u8fdf:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->delay:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms\n\u5206\u8fa8\u7387:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->mScreenWidth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->mScreenHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u5e27\u7387:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u7801\u7387:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/igrs/util/RuntimeInfo;->info_bit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->info:Ljava/lang/String;

    .line 157
    iget-object v1, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->txt_info:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->random:Ljava/util/Random;

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 160
    iget-object v2, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->random:Ljava/util/Random;

    invoke-virtual {v2, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 161
    iget-object v3, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->random:Ljava/util/Random;

    invoke-virtual {v3, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 162
    invoke-static {v0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 163
    iget-object v1, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->txt_info:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 47
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RuntimeInfoService->onCreate this:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v0, "window"

    .line 49
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/RuntimeInfoService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->windowManager:Landroid/view/WindowManager;

    .line 50
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 51
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 52
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 53
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_width:I

    .line 54
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_height:I

    .line 55
    iget v0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    if-le v0, v2, :cond_0

    .line 56
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_width:I

    .line 57
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_height:I

    goto :goto_0

    .line 59
    :cond_0
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_width:I

    .line 60
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->l_height:I

    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "RuntimeInfoService->onDestroy start"

    .line 118
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->isExit:Z

    .line 120
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->uiHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 121
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 122
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 123
    iget-object v1, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 112
    invoke-virtual {p0}, Lcom/igrs/freelink/service/RuntimeInfoService;->showFloatingWindow()V

    const/4 p1, 0x1

    return p1
.end method

.method protected showFloatingWindow()V
    .locals 4

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RuntimeInfoService->showFloatingWindow->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 72
    iget-object v1, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 74
    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 75
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0b0042

    const/4 v3, 0x0

    .line 76
    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    .line 77
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 78
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 79
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    const v2, 0x7f08023e

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->txt_info:Landroid/widget/TextView;

    .line 80
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 81
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->txt_info:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 82
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v2, 0x7f6

    .line 84
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v2, 0x1

    .line 88
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v2, 0x53

    .line 89
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v2, 0x38

    .line 90
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v2, -0x2

    .line 91
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 92
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const v2, 0x3f333333    # 0.7f

    .line 93
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 94
    iget-object v2, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->windowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->displayView:Landroid/view/View;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/service/RuntimeInfoService;->uiHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
