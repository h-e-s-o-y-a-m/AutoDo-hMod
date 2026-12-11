.class Lcom/igrs/igrsota/VersionHelper$4$1;
.super Ljava/lang/Object;
.source "VersionHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/VersionHelper$4;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/igrsota/VersionHelper$4;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/VersionHelper$4;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iput-object p2, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 p1, 0x1

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v0, v0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object v0

    new-array v1, p1, [J

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v2, v2, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v2

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager;->remove([J)I

    .line 416
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v1, v1, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v1}, Lcom/igrs/igrsota/VersionHelper;->access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 417
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v1, v1, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v1}, Lcom/igrs/igrsota/VersionHelper;->access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 420
    :catch_0
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v0, v0, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v1, v1, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v1}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v2, v2, Lcom/igrs/igrsota/VersionHelper$4;->val$request:Landroid/app/DownloadManager$Request;

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/igrs/igrsota/VersionHelper;->access$802(Lcom/igrs/igrsota/VersionHelper;J)J

    .line 421
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v1, v1, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v1}, Lcom/igrs/igrsota/VersionHelper;->access$1300(Lcom/igrs/igrsota/VersionHelper;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 422
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://downloads/my_downloads"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object v2, v2, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$1200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 424
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->this$1:Lcom/igrs/igrsota/VersionHelper$4;

    iget-object p1, p1, Lcom/igrs/igrsota/VersionHelper$4;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->val$context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/igrs/igrsota/VersionHelper;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 425
    invoke-static {}, Lcom/igrs/igrsota/util/ToastUtil;->getInstance()Lcom/igrs/igrsota/util/ToastUtil;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$4$1;->val$context:Landroid/content/Context;

    sget v1, Lcom/igrs/igrsota/R$string;->download_apk_failed_retry:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/igrsota/util/ToastUtil;->showLong(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
