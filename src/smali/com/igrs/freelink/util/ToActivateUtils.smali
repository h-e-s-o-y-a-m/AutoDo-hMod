.class public Lcom/igrs/freelink/util/ToActivateUtils;
.super Ljava/lang/Object;
.source "ToActivateUtils.java"


# static fields
.field private static alertDialog:Lcom/igrs/dialog/AlertDialog;

.field private static cmd0:Lcom/igrs/event/Cmd_0;

.field private static loadingDialog:Lcom/igrs/dialog/LoadingDialog;

.field private static mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getCmd0()Lcom/igrs/event/Cmd_0;
    .locals 1

    .line 32
    sget-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->cmd0:Lcom/igrs/event/Cmd_0;

    return-object v0
.end method

.method private static onActivate(Lcom/igrs/event/Cmd_0;)V
    .locals 10

    if-eqz p0, :cond_0

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data===cmd_0==VIN="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/event/Cmd_0;->VIN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/event/Cmd_0;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",versionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/event/Cmd_0;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",versionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/event/Cmd_0;->versionCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 77
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->showLoading()V

    .line 78
    sget-object v0, Lcom/igrs/licence/LicenceHelper;->INSTANCE:Lcom/igrs/licence/LicenceHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/licence/LicenceHelper;->setTest(Z)V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "V"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/event/Cmd_0;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 81
    new-instance v9, Lcom/igrs/licence/entity/ActiveParam;

    .line 82
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    const v2, 0x7f0f001d

    invoke-virtual {v1, v2}, Lcom/igrs/freelink/MyApplication;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lcom/igrs/event/Cmd_0;->versionCode:I

    iget-object v5, p0, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    const-string v6, "AutoLink0001"

    iget-object v7, p0, Lcom/igrs/event/Cmd_0;->VIN:Ljava/lang/String;

    iget-object v8, p0, Lcom/igrs/event/Cmd_0;->packageName:Ljava/lang/String;

    move-object v1, v9

    move-object v3, v0

    invoke-direct/range {v1 .. v8}, Lcom/igrs/licence/entity/ActiveParam;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    sget-object v1, Lcom/igrs/licence/LicenceHelper;->INSTANCE:Lcom/igrs/licence/LicenceHelper;

    new-instance v2, Lcom/igrs/freelink/util/ToActivateUtils$1;

    invoke-direct {v2, p0, v0}, Lcom/igrs/freelink/util/ToActivateUtils$1;-><init>(Lcom/igrs/event/Cmd_0;Ljava/lang/String;)V

    invoke-virtual {v1, v9, v2}, Lcom/igrs/licence/LicenceHelper;->createActiveOrder(Lcom/igrs/licence/entity/ActiveParam;Lcom/igrs/licence/LicenceHelper$LicenceBack;)V

    :cond_0
    return-void
.end method

.method public static onDismiss()V
    .locals 1

    .line 159
    sget-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0}, Lcom/igrs/dialog/LoadingDialog;->dismiss()V

    const/4 v0, 0x0

    .line 161
    sput-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    :cond_0
    return-void
.end method

.method public static showActivateDialog(Lcom/igrs/event/Cmd_0;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 43
    :cond_0
    sput-object p0, Lcom/igrs/freelink/util/ToActivateUtils;->cmd0:Lcom/igrs/event/Cmd_0;

    .line 45
    :try_start_0
    sget-object p0, Lcom/igrs/freelink/util/ToActivateUtils;->mContext:Landroid/content/Context;

    const v0, 0x7f0f010e

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->mContext:Landroid/content/Context;

    const v1, 0x7f0f0122

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/util/ToActivateUtils;->toActivateDialog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static showLoading()V
    .locals 3

    .line 143
    sget-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_0

    return-void

    .line 147
    :cond_0
    :try_start_0
    new-instance v0, Lcom/igrs/dialog/LoadingDialog;

    sget-object v1, Lcom/igrs/freelink/util/ToActivateUtils;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/igrs/dialog/LoadingDialog;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    .line 148
    sget-object v1, Lcom/igrs/freelink/util/ToActivateUtils;->mContext:Landroid/content/Context;

    const v2, 0x7f0f0103

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    .line 149
    sget-object v0, Lcom/igrs/freelink/util/ToActivateUtils;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {v0}, Lcom/igrs/dialog/LoadingDialog;->show()Lcom/igrs/dialog/LoadingDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 151
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static toActivateDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 54
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result p0

    if-nez p0, :cond_0

    .line 56
    sget-object p0, Lcom/igrs/freelink/util/ToActivateUtils;->cmd0:Lcom/igrs/event/Cmd_0;

    invoke-static {p0}, Lcom/igrs/freelink/util/ToActivateUtils;->onActivate(Lcom/igrs/event/Cmd_0;)V

    .line 58
    :cond_0
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p0

    const/4 p1, 0x0

    iput p1, p0, Lcom/igrs/event/Cmd_0;->activeState:I

    .line 59
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance p1, Lcom/igrs/event/TcpEvent;

    const/16 v0, 0x2765

    invoke-direct {p1, v0}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {p0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
