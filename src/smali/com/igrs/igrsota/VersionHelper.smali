.class public Lcom/igrs/igrsota/VersionHelper;
.super Ljava/lang/Object;
.source "VersionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;,
        Lcom/igrs/igrsota/VersionHelper$VersionBack;
    }
.end annotation


# static fields
.field public static final CODE_DOWN_CANCEL:I = 0x3

.field public static final CODE_GET_VERSION_ERR:I = 0x2

.field public static final CODE_NONE:I = 0x0

.field public static final CODE_REQ_INSTALL:I = 0x3e9

.field public static final CODE_TIME_OUT:I = 0x1

.field public static application:Landroid/app/Application; = null

.field public static isTest:Z = false


# instance fields
.field private apkSize:D

.field private final checkParams:Lcom/igrs/igrsota/entity/CheckParams;

.field private dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

.field private downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

.field private enforce:Z

.field private finishTimer:Ljava/util/Timer;

.field private mDownloadManager:Landroid/app/DownloadManager;

.field private mDownloadReceiver:Landroid/content/BroadcastReceiver;

.field private mReqId:J

.field private networkReceiver:Landroid/content/BroadcastReceiver;

.field private versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

.field private versionData:Lcom/igrs/igrsota/entity/VersionData;

.field private versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

.field private final weakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/igrs/igrsota/entity/CheckParams;Lcom/igrs/igrsota/VersionHelper$VersionBack;)V
    .locals 5

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/igrs/igrsota/VersionHelper;->enforce:Z

    .line 70
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    .line 87
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    sput-object v1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    .line 88
    invoke-static {}, Lcom/igrs/igrsota/util/ToastUtil;->getInstance()Lcom/igrs/igrsota/util/ToastUtil;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/igrs/igrsota/util/ToastUtil;->init(Landroid/app/Application;)V

    .line 89
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->weakReference:Ljava/lang/ref/WeakReference;

    .line 90
    iput-object p3, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    .line 91
    iput-object p2, p0, Lcom/igrs/igrsota/VersionHelper;->checkParams:Lcom/igrs/igrsota/entity/CheckParams;

    .line 93
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x2000

    .line 94
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    .line 95
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 96
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 97
    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/igrs/igrsota/entity/CheckParams;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 98
    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 99
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 100
    invoke-direct {p0, v2}, Lcom/igrs/igrsota/VersionHelper;->parseApkSize(I)Ljava/math/BigDecimal;

    move-result-object v2

    .line 101
    invoke-virtual {v2}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v2

    iput-wide v2, p0, Lcom/igrs/igrsota/VersionHelper;->apkSize:D

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 104
    :cond_1
    invoke-virtual {p2}, Lcom/igrs/igrsota/entity/CheckParams;->getVersionCode()I

    move-result v0

    invoke-virtual {p2}, Lcom/igrs/igrsota/entity/CheckParams;->getVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/igrs/igrsota/entity/CheckParams;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, v1, p2}, Lcom/igrs/igrsota/VersionHelper;->getServerVerCode(ILjava/lang/String;Ljava/lang/String;)V

    .line 105
    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    new-instance v0, Lcom/igrs/igrsota/VersionHelper$1;

    invoke-direct {v0, p0, p3, p1}, Lcom/igrs/igrsota/VersionHelper$1;-><init>(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/VersionHelper$VersionBack;Landroid/app/Activity;)V

    const-wide/16 v1, 0x2710

    invoke-virtual {p2, v0, v1, v2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/igrsota/VersionHelper;)Ljava/util/Timer;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$002(Lcom/igrs/igrsota/VersionHelper;Ljava/util/Timer;)Ljava/util/Timer;
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    return-object p1
.end method

.method static synthetic access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/dialog/VersionDownFileDialog;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    return-object p1
.end method

.method static synthetic access$102(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/entity/VersionData;)Lcom/igrs/igrsota/entity/VersionData;
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/CheckParams;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->checkParams:Lcom/igrs/igrsota/entity/CheckParams;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/igrsota/VersionHelper;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lcom/igrs/igrsota/VersionHelper;->enforce:Z

    return p0
.end method

.method static synthetic access$302(Lcom/igrs/igrsota/VersionHelper;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/igrs/igrsota/VersionHelper;->enforce:Z

    return p1
.end method

.method static synthetic access$400(Lcom/igrs/igrsota/VersionHelper;)D
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/igrs/igrsota/VersionHelper;->apkSize:D

    return-wide v0
.end method

.method static synthetic access$402(Lcom/igrs/igrsota/VersionHelper;D)D
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/igrs/igrsota/VersionHelper;->apkSize:D

    return-wide p1
.end method

.method static synthetic access$500(Lcom/igrs/igrsota/VersionHelper;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->weakReference:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/igrsota/VersionHelper;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/igrs/igrsota/VersionHelper;->downloadAPK()V

    return-void
.end method

.method static synthetic access$700(Lcom/igrs/igrsota/VersionHelper;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/igrs/igrsota/VersionHelper;->doNewVersionUpdate()V

    return-void
.end method

.method static synthetic access$800(Lcom/igrs/igrsota/VersionHelper;)J
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J

    return-wide v0
.end method

.method static synthetic access$802(Lcom/igrs/igrsota/VersionHelper;J)J
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J

    return-wide p1
.end method

.method static synthetic access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadManager:Landroid/app/DownloadManager;

    return-object p0
.end method

.method private doNewVersionUpdate()V
    .locals 4

    .line 210
    :try_start_0
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->weakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 212
    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    if-eqz v1, :cond_0

    .line 213
    invoke-virtual {v1}, Lcom/igrs/igrsota/dialog/VersionDialog;->dismiss()V

    .line 215
    :cond_0
    new-instance v1, Lcom/igrs/igrsota/dialog/VersionDialog;

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->checkParams:Lcom/igrs/igrsota/entity/CheckParams;

    invoke-virtual {v2}, Lcom/igrs/igrsota/entity/CheckParams;->getVersionName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    invoke-direct {v1, v0, v2, v3}, Lcom/igrs/igrsota/dialog/VersionDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/igrs/igrsota/entity/VersionData;)V

    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    const/4 v2, 0x0

    .line 216
    invoke-virtual {v1, v2}, Lcom/igrs/igrsota/dialog/VersionDialog;->setCancelable(Z)V

    .line 217
    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    sget v2, Lcom/igrs/igrsota/R$string;->update:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/igrsota/VersionHelper;)V

    invoke-virtual {v1, v2, v3}, Lcom/igrs/igrsota/dialog/VersionDialog;->setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 222
    iget-boolean v1, p0, Lcom/igrs/igrsota/VersionHelper;->enforce:Z

    if-nez v1, :cond_1

    .line 223
    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    sget v2, Lcom/igrs/igrsota/R$string;->cancel:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/igrsota/VersionHelper;)V

    invoke-virtual {v1, v0, v2}, Lcom/igrs/igrsota/dialog/VersionDialog;->setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "context-----leaked--------is null "

    .line 231
    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private downloadAPK()V
    .locals 7

    const-string v0, "appName:"

    .line 236
    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->weakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_2

    .line 239
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "downloadAPK downloadUrl="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v3, v3, Lcom/igrs/igrsota/entity/VersionData;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 268
    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v2, v2, Lcom/igrs/igrsota/entity/VersionData;->downloadUrl:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 269
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "apk_length="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "downloadAPK"

    invoke-static {v5, v4}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, ""

    if-le v2, v3, :cond_0

    .line 273
    :try_start_0
    iget-object v6, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v6, v6, Lcom/igrs/igrsota/entity/VersionData;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 274
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :catch_0
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 281
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 282
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 283
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "del file------:"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "down file------:"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    new-instance v2, Landroid/app/DownloadManager$Request;

    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v5, v5, Lcom/igrs/igrsota/entity/VersionData;->downloadUrl:Ljava/lang/String;

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 288
    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v5, v5, Lcom/igrs/igrsota/entity/VersionData;->appname:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 290
    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper;->versionData:Lcom/igrs/igrsota/entity/VersionData;

    iget-object v5, v5, Lcom/igrs/igrsota/entity/VersionData;->description:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 292
    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 294
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/DownloadManager$Request;->setDestinationUri(Landroid/net/Uri;)Landroid/app/DownloadManager$Request;

    const-string v0, "application/vnd.android.package-archive"

    .line 295
    invoke-virtual {v2, v0}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    const-string v0, "download"

    .line 297
    invoke-virtual {v1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    iput-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadManager:Landroid/app/DownloadManager;

    .line 298
    new-instance v0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    new-instance v5, Landroid/os/Handler;

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v5}, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;-><init>(Lcom/igrs/igrsota/VersionHelper;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    .line 299
    new-instance v0, Lcom/igrs/igrsota/VersionHelper$3;

    invoke-direct {v0, p0, v4, v1}, Lcom/igrs/igrsota/VersionHelper$3;-><init>(Lcom/igrs/igrsota/VersionHelper;Ljava/lang/String;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    .line 382
    new-instance v0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    invoke-direct {v0, v1}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    const/4 v4, 0x0

    .line 383
    invoke-virtual {v0, v4}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->setCancelable(Z)V

    .line 384
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    sget v4, Lcom/igrs/igrsota/R$string;->cancel_download:I

    invoke-virtual {v1, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/igrs/igrsota/VersionHelper$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/igrsota/VersionHelper;)V

    invoke-virtual {v0, v1, v4}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 396
    new-instance v0, Lcom/igrs/igrsota/VersionHelper$4;

    invoke-direct {v0, p0, v2}, Lcom/igrs/igrsota/VersionHelper$4;-><init>(Lcom/igrs/igrsota/VersionHelper;Landroid/app/DownloadManager$Request;)V

    iput-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->networkReceiver:Landroid/content/BroadcastReceiver;

    .line 452
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 453
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    .line 454
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.ACL_DISCONNECTED"

    .line 455
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 456
    sget-object v1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->networkReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 457
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v2, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 458
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://downloads/my_downloads"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_2
    return-void
.end method

.method private parseApkSize(I)Ljava/math/BigDecimal;
    .locals 5

    .line 572
    new-instance v0, Ljava/math/BigDecimal;

    int-to-double v1, p1

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr v1, v3

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x2

    const/4 v1, 0x1

    .line 573
    invoke-virtual {v0, p1, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getServerVerCode(ILjava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "V"

    .line 116
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "deviceModel"

    .line 118
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "versionCode"

    .line 119
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "versionName"

    .line 120
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "packageName"

    .line 121
    invoke-virtual {v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    invoke-static {}, Lcom/igrs/igrsota/util/HttpUtils;->getInstance()Lcom/igrs/igrsota/util/HttpUtils;

    move-result-object p2

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/igrs/igrsota/VersionHelper$2;

    invoke-direct {v0, p0, p1}, Lcom/igrs/igrsota/VersionHelper$2;-><init>(Lcom/igrs/igrsota/VersionHelper;I)V

    const-string p1, "check"

    invoke-virtual {p2, p1, p3, v0}, Lcom/igrs/igrsota/util/HttpUtils;->post(Ljava/lang/String;Ljava/lang/String;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V

    return-void

    :catch_0
    move-exception p1

    .line 123
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public isNetworkAvailable(Landroid/content/Context;)Z
    .locals 1

    .line 473
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 479
    :cond_0
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 480
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method synthetic lambda$doNewVersionUpdate$0$com-igrs-igrsota-VersionHelper(Landroid/view/View;)V
    .locals 0

    .line 218
    invoke-direct {p0}, Lcom/igrs/igrsota/VersionHelper;->downloadAPK()V

    .line 219
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    invoke-virtual {p1}, Lcom/igrs/igrsota/dialog/VersionDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$doNewVersionUpdate$1$com-igrs-igrsota-VersionHelper(Landroid/view/View;)V
    .locals 2

    .line 224
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    const-string v1, ""

    .line 225
    invoke-interface {p1, v0, v1}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    .line 226
    :cond_0
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    invoke-virtual {p1}, Lcom/igrs/igrsota/dialog/VersionDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$downloadAPK$2$com-igrs-igrsota-VersionHelper(Landroid/view/View;)V
    .locals 4

    .line 385
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    invoke-virtual {p1}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->dismiss()V

    .line 387
    :try_start_0
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadManager:Landroid/app/DownloadManager;

    const/4 v0, 0x1

    new-array v0, v0, [J

    iget-wide v1, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->remove([J)I

    .line 388
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 389
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const-wide/16 v0, -0x1

    .line 390
    iput-wide v0, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 393
    :catch_0
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 6

    .line 539
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 540
    invoke-virtual {v0}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->dismiss()V

    .line 541
    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->versionDownFileDialog:Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    .line 543
    :cond_0
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    if-eqz v0, :cond_1

    .line 544
    invoke-virtual {v0}, Lcom/igrs/igrsota/dialog/VersionDialog;->dismiss()V

    .line 545
    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->dialog:Lcom/igrs/igrsota/dialog/VersionDialog;

    .line 547
    :cond_1
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->networkReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2

    .line 549
    :try_start_0
    sget-object v2, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {v2, v0}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 550
    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->networkReceiver:Landroid/content/BroadcastReceiver;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 555
    :catch_0
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadManager:Landroid/app/DownloadManager;

    const/4 v2, 0x1

    new-array v2, v2, [J

    iget-wide v3, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J

    const/4 v5, 0x0

    aput-wide v3, v2, v5

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I

    .line 556
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->downloadChangeObserver:Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 557
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const-wide/16 v2, -0x1

    .line 558
    iput-wide v2, p0, Lcom/igrs/igrsota/VersionHelper;->mReqId:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 561
    :catch_1
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    if-eqz v0, :cond_3

    .line 562
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 563
    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->finishTimer:Ljava/util/Timer;

    .line 565
    :cond_3
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    if-eqz v0, :cond_4

    .line 566
    iput-object v1, p0, Lcom/igrs/igrsota/VersionHelper;->versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    :cond_4
    return-void
.end method
