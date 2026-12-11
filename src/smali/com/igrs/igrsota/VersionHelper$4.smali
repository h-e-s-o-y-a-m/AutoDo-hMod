.class Lcom/igrs/igrsota/VersionHelper$4;
.super Landroid/content/BroadcastReceiver;
.source "VersionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/VersionHelper;->downloadAPK()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/igrsota/VersionHelper;

.field final synthetic val$request:Landroid/app/DownloadManager$Request;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/VersionHelper;Landroid/app/DownloadManager$Request;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iput-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->val$request:Landroid/app/DownloadManager$Request;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 399
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "action: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->w(Ljava/lang/String;)V

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 400
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "networkInfo"

    .line 401
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/NetworkInfo;

    .line 402
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v0

    sget-object v1, Landroid/net/NetworkInfo$State;->DISCONNECTED:Landroid/net/NetworkInfo$State;

    invoke-virtual {v0, v1}, Landroid/net/NetworkInfo$State;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 404
    :try_start_0
    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object p2

    new-array v0, v2, [J

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v2

    aput-wide v2, v0, v1

    invoke-virtual {p2, v0}, Landroid/app/DownloadManager;->remove([J)I

    .line 405
    sget-object p2, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {p2}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 406
    sget-object p2, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "e->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 410
    :goto_0
    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 411
    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object p2

    sget v0, Lcom/igrs/igrsota/R$string;->retry:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/igrs/igrsota/VersionHelper$4$1;

    invoke-direct {v1, p0, p1}, Lcom/igrs/igrsota/VersionHelper$4$1;-><init>(Lcom/igrs/igrsota/VersionHelper$4;Landroid/content/Context;)V

    invoke-virtual {p2, v0, v1}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 430
    :cond_0
    invoke-static {}, Lcom/igrs/igrsota/util/ToastUtil;->getInstance()Lcom/igrs/igrsota/util/ToastUtil;

    move-result-object p2

    sget v0, Lcom/igrs/igrsota/R$string;->download_apk_failed_retry:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/igrs/igrsota/util/ToastUtil;->showLong(Ljava/lang/CharSequence;)V

    const-string p1, "BaseService->broadcastReceiver->wifi\u65ad\u5f00"

    .line 431
    invoke-static {p1}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 432
    :cond_1
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object p1

    sget-object v0, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    invoke-virtual {p1, v0}, Landroid/net/NetworkInfo$State;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 433
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BaseService->broadcastReceiver->wifi\u8fde\u63a5 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 434
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 437
    :try_start_1
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object p1

    new-array p2, v2, [J

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v3

    aput-wide v3, p2, v1

    invoke-virtual {p1, p2}, Landroid/app/DownloadManager;->remove([J)I

    .line 438
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 439
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 442
    :catch_1
    :try_start_2
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4;->val$request:Landroid/app/DownloadManager$Request;

    invoke-virtual {p2, v0}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/igrs/igrsota/VersionHelper;->access$802(Lcom/igrs/igrsota/VersionHelper;J)J

    .line 443
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p2}, Lcom/igrs/igrsota/VersionHelper;->access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;

    move-result-object p2

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 444
    sget-object p1, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "content://downloads/my_downloads"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    move-result-object v0

    invoke-virtual {p1, p2, v2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    :goto_1
    return-void
.end method
