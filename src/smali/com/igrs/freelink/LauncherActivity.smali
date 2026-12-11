.class public Lcom/igrs/freelink/LauncherActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LauncherActivity.java"


# instance fields
.field private PERMISSIONS:[Ljava/lang/String;

.field private final REQUEST_CODE:I

.field REQUEST_OVERLAY_PERMISSION:I

.field REQUEST_POWER:I

.field private alertDialog:Lcom/igrs/dialog/AlertDialog;

.field private cnt:I

.field countDownTimer:Landroid/os/CountDownTimer;

.field private dialog:Lcom/igrs/dialog/AgreementDialog;

.field handler:Landroid/os/Handler;

.field private isFrist:Z

.field private timer:Ljava/util/Timer;

.field private timerTask:Ljava/util/TimerTask;

.field versionHelper:Lcom/igrs/igrsota/VersionHelper;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lcom/igrs/freelink/LauncherActivity;->isFrist:Z

    const/16 v0, 0x7b

    .line 182
    iput v0, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_CODE:I

    const/4 v0, 0x0

    .line 185
    iput v0, p0, Lcom/igrs/freelink/LauncherActivity;->cnt:I

    const/16 v0, 0x3e9

    .line 319
    iput v0, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_OVERLAY_PERMISSION:I

    const/16 v0, 0x3ea

    .line 320
    iput v0, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_POWER:I

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/LauncherActivity;)I
    .locals 0

    .line 46
    iget p0, p0, Lcom/igrs/freelink/LauncherActivity;->cnt:I

    return p0
.end method

.method static synthetic access$002(Lcom/igrs/freelink/LauncherActivity;I)I
    .locals 0

    .line 46
    iput p1, p0, Lcom/igrs/freelink/LauncherActivity;->cnt:I

    return p1
.end method

.method static synthetic access$008(Lcom/igrs/freelink/LauncherActivity;)I
    .locals 2

    .line 46
    iget v0, p0, Lcom/igrs/freelink/LauncherActivity;->cnt:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/freelink/LauncherActivity;->cnt:I

    return v0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/LauncherActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->toMain()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/freelink/LauncherActivity;)Lcom/igrs/dialog/AlertDialog;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    return-object p0
.end method

.method static synthetic access$202(Lcom/igrs/freelink/LauncherActivity;Lcom/igrs/dialog/AlertDialog;)Lcom/igrs/dialog/AlertDialog;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    return-object p1
.end method

.method static synthetic access$300(Lcom/igrs/freelink/LauncherActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->checkAllDialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/igrs/freelink/LauncherActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->checkPrm()V

    return-void
.end method

.method private checkAllDialog()V
    .locals 2

    .line 371
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getIdentification()I

    move-result v0

    if-eqz v0, :cond_0

    .line 372
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->checkPrm()V

    goto :goto_0

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->dialog:Lcom/igrs/dialog/AgreementDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/igrs/dialog/AgreementDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 377
    :cond_1
    new-instance v0, Lcom/igrs/dialog/AgreementDialog;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/AgreementDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->dialog:Lcom/igrs/dialog/AgreementDialog;

    .line 378
    invoke-virtual {v0}, Lcom/igrs/dialog/AgreementDialog;->show()V

    .line 379
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->dialog:Lcom/igrs/dialog/AgreementDialog;

    new-instance v1, Lcom/igrs/freelink/LauncherActivity$5;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/LauncherActivity$5;-><init>(Lcom/igrs/freelink/LauncherActivity;)V

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AgreementDialog;->setOnClickListener(Lcom/igrs/dialog/AgreementDialog$OnClickListener;)V

    :goto_0
    return-void
.end method

.method private checkPrm()V
    .locals 23

    move-object/from16 v0, p0

    .line 100
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 101
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_0

    const-string v4, "android.permission.RECORD_AUDIO"

    const-string v5, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v6, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v7, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v8, "android.permission.ACCESS_FINE_LOCATION"

    const-string v9, "android.permission.RECEIVE_WAP_PUSH"

    const-string v10, "android.permission.NEARBY_WIFI_DEVICES"

    const-string v11, "android.permission.RECEIVE_MMS"

    const-string v12, "android.permission.RECEIVE_SMS"

    const-string v13, "android.permission.READ_PHONE_STATE"

    const-string v14, "android.permission.READ_SMS"

    const-string v15, "android.permission.BLUETOOTH"

    const-string v16, "android.permission.BLUETOOTH_ADMIN"

    const-string v17, "android.permission.BLUETOOTH_CONNECT"

    const-string v18, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v19, "android.permission.BLUETOOTH_SCAN"

    const-string v20, "android.permission.CHANGE_WIFI_MULTICAST_STATE"

    .line 102
    filled-new-array/range {v4 .. v20}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/igrs/freelink/LauncherActivity;->PERMISSIONS:[Ljava/lang/String;

    goto :goto_0

    .line 120
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_1

    const-string v4, "android.permission.RECORD_AUDIO"

    const-string v5, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v6, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v7, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v8, "android.permission.ACCESS_FINE_LOCATION"

    const-string v9, "android.permission.ACCESS_WIFI_STATE"

    const-string v10, "android.permission.CHANGE_WIFI_STATE"

    const-string v11, "android.permission.ACCESS_NETWORK_STATE"

    const-string v12, "android.permission.RECEIVE_WAP_PUSH"

    const-string v13, "android.permission.RECEIVE_MMS"

    const-string v14, "android.permission.RECEIVE_SMS"

    const-string v15, "android.permission.READ_PHONE_STATE"

    const-string v16, "android.permission.READ_SMS"

    const-string v17, "android.permission.BLUETOOTH"

    const-string v18, "android.permission.BLUETOOTH_ADMIN"

    const-string v19, "android.permission.BLUETOOTH_CONNECT"

    const-string v20, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v21, "android.permission.BLUETOOTH_SCAN"

    const-string v22, "android.permission.CHANGE_WIFI_MULTICAST_STATE"

    .line 121
    filled-new-array/range {v4 .. v22}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/igrs/freelink/LauncherActivity;->PERMISSIONS:[Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v3, "android.permission.RECORD_AUDIO"

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    const-string v6, "android.permission.ACCESS_WIFI_STATE"

    const-string v7, "android.permission.CHANGE_WIFI_STATE"

    const-string v8, "android.permission.CHANGE_NETWORK_STATE"

    const-string v9, "android.permission.ACCESS_NETWORK_STATE"

    const-string v10, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v11, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v12, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v13, "android.permission.ACCESS_FINE_LOCATION"

    const-string v14, "android.permission.RECEIVE_WAP_PUSH"

    const-string v15, "android.permission.RECEIVE_MMS"

    const-string v16, "android.permission.RECEIVE_SMS"

    const-string v17, "android.permission.READ_PHONE_STATE"

    const-string v18, "android.permission.READ_SMS"

    const-string v19, "android.permission.BLUETOOTH"

    const-string v20, "android.permission.BLUETOOTH_ADMIN"

    const-string v21, "android.permission.CHANGE_WIFI_MULTICAST_STATE"

    .line 142
    filled-new-array/range {v3 .. v21}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/igrs/freelink/LauncherActivity;->PERMISSIONS:[Ljava/lang/String;

    .line 164
    :goto_0
    iget-object v2, v0, Lcom/igrs/freelink/LauncherActivity;->PERMISSIONS:[Ljava/lang/String;

    # autodofix: без SMS/MMS/WAP push — приложению они не нужны
    invoke-static {v2}, Lcom/igrs/fix/PermFilter;->filter([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/igrs/freelink/LauncherActivity;->PERMISSIONS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 165
    invoke-static {v0, v5}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_2

    .line 166
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 173
    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 174
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 175
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/16 v2, 0x7b

    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_2

    .line 178
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/igrs/freelink/LauncherActivity;->currentDown()V

    :goto_2
    return-void
.end method

.method private currentDown()V
    .locals 7

    .line 188
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->timer:Ljava/util/Timer;

    .line 189
    new-instance v2, Lcom/igrs/freelink/LauncherActivity$1;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/LauncherActivity$1;-><init>(Lcom/igrs/freelink/LauncherActivity;)V

    iput-object v2, p0, Lcom/igrs/freelink/LauncherActivity;->timerTask:Ljava/util/TimerTask;

    .line 205
    iget-object v1, p0, Lcom/igrs/freelink/LauncherActivity;->timer:Ljava/util/Timer;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x3e8

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method private stopTimerTask()V
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->timerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->timer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 293
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 294
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->timerTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    :cond_0
    return-void
.end method

.method private toMain()V
    .locals 4

    const-string v0, "package:"

    .line 212
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Google"

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 213
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 214
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    if-eqz v0, :cond_0

    return-void

    .line 217
    :cond_0
    new-instance v0, Lcom/igrs/dialog/AlertDialog;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/AlertDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    const/4 v1, 0x0

    .line 218
    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AlertDialog;->setCancelable(Z)V

    .line 219
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f001d

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x7f0f00c5

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AlertDialog;->setTitle(Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    const v1, 0x7f0f00c6

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/igrs/freelink/LauncherActivity$2;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/LauncherActivity$2;-><init>(Lcom/igrs/freelink/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/igrs/dialog/AlertDialog;->setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    const v1, 0x7f0f002f

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/igrs/freelink/LauncherActivity$3;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/LauncherActivity$3;-><init>(Lcom/igrs/freelink/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/igrs/dialog/AlertDialog;->setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void

    .line 240
    :cond_1
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->getIgnore_battery()Z

    move-result v1

    if-nez v1, :cond_3

    :try_start_0
    const-string v1, "power"

    .line 242
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 243
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 244
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 245
    iget v0, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_POWER:I

    invoke-virtual {p0, v1, v0}, Lcom/igrs/freelink/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 249
    :catch_0
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v1, "HUAWEI"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 251
    :cond_2
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 252
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.huawei.systemmanager"

    const-string v3, "com.huawei.systemmanager.optimize.process.ProtectActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 255
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 267
    :catch_1
    :cond_3
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->IsSecurityPrivacy()Z

    move-result v0

    if-nez v0, :cond_4

    .line 269
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/SecurityPrivacyActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 271
    :cond_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    .line 273
    :goto_0
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->finish()V

    return-void
.end method

.method private update()V
    .locals 7

    const-string v0, " code= "

    .line 342
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 343
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 345
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 346
    iget v4, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    const-string v5, "versionCallback"

    .line 347
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " name= "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    new-instance v0, Lcom/igrs/igrsota/VersionHelper;

    new-instance v5, Lcom/igrs/igrsota/entity/CheckParams;

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {v5, v4, v2, v1, v3}, Lcom/igrs/igrsota/entity/CheckParams;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v1, Lcom/igrs/freelink/LauncherActivity$4;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/LauncherActivity$4;-><init>(Lcom/igrs/freelink/LauncherActivity;)V

    invoke-direct {v0, p0, v5, v1}, Lcom/igrs/igrsota/VersionHelper;-><init>(Landroid/app/Activity;Lcom/igrs/igrsota/entity/CheckParams;Lcom/igrs/igrsota/VersionHelper$VersionBack;)V

    iput-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->versionHelper:Lcom/igrs/igrsota/VersionHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 325
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 326
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult-> into requestCode:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " resultCode:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 327
    iget p3, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_OVERLAY_PERMISSION:I

    if-eq p1, p3, :cond_1

    iget p3, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_POWER:I

    if-ne p1, p3, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult->requestCode:"

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    .line 328
    :cond_1
    :goto_0
    iget p2, p0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_POWER:I

    if-ne p1, p2, :cond_2

    .line 329
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/igrs/util/ConfigUtil;->setIgnore_battery(Z)V

    .line 331
    :cond_2
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->toMain()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 57
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/high16 v0, 0x400000

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->finish()V

    return-void

    .line 62
    :cond_0
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    const/4 p1, 0x1

    .line 63
    invoke-static {p0, p1}, Lcom/igrs/statusBar/StatusBarCompat;->translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;Z)V

    .line 64
    # hmod: значки статус-бара по теме (тёмные на светлой заставке)
    invoke-static {p0}, Lcom/igrs/fix/Ui;->statusBar(Landroid/app/Activity;)V

    const p1, 0x7f0b001f

    .line 65
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/LauncherActivity;->setContentView(I)V

    const p1, 0x7f0800f6

    .line 66
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 67
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "zh"

    .line 68
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    # autodofix: китайская картинка-слоган не показывается никогда, вместо неё текст hmod_slogan_*
    goto :cond_1

    .line 69
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 71
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 73
    :goto_0
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->isTaskRoot()Z

    move-result p1

    if-nez p1, :cond_2

    .line 74
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 75
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InitActivity onCreate action"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 77
    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "android.intent.action.MAIN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 78
    invoke-virtual {p0}, Lcom/igrs/freelink/LauncherActivity;->finish()V

    .line 81
    :cond_2
    # AutoDoFix: проверка обновлений отключена, официальный APK не встанет поверх (другая подпись).
    # Дальнейший запуск (соглашение, разрешения, главный экран) раньше шёл из её колбэка.
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->checkAllDialog()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 309
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 310
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onRequestPermissionsResult->requestCode:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 311
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->toMain()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 89
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 287
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 288
    invoke-direct {p0}, Lcom/igrs/freelink/LauncherActivity;->stopTimerTask()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity;->countDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 304
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
