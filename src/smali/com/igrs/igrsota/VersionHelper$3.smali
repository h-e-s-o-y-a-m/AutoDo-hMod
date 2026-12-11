.class Lcom/igrs/igrsota/VersionHelper$3;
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

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$finalAppName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/VersionHelper;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iput-object p2, p0, Lcom/igrs/igrsota/VersionHelper$3;->val$finalAppName:Ljava/lang/String;

    iput-object p3, p0, Lcom/igrs/igrsota/VersionHelper$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const-string v0, "extra_download_id"

    const-wide/16 v1, -0x1

    .line 303
    invoke-virtual {p2, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6536\u5230\u5e7f\u64ad---onReceive>"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " mReqId:"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " completeDownLoadId:"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/igrsota/util/LogUtil;->i(Ljava/lang/String;)V

    .line 306
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.action.VIEW"

    .line 308
    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 310
    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 362
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 363
    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$3;->val$finalAppName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "com.igrs.auto.fix.igrsota.fileProvider"

    .line 362
    invoke-static {p1, v1, v0}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x3

    .line 364
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 367
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 368
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->downloadComplete(Landroid/net/Uri;)V

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 371
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->dismiss()V

    .line 372
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/igrsota/VersionHelper;->access$1002(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/dialog/VersionDownFileDialog;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    .line 374
    :cond_1
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$3;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/CheckParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/igrsota/entity/CheckParams;->isAutoInstall()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "application/vnd.android.package-archive"

    .line 375
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 376
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$3;->val$activity:Landroid/app/Activity;

    const/16 v0, 0x3e9

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_2
    return-void
.end method
