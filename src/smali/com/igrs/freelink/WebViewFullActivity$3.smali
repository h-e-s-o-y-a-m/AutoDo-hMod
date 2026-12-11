.class Lcom/igrs/freelink/WebViewFullActivity$3;
.super Landroid/os/Handler;
.source "WebViewFullActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/WebViewFullActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/WebViewFullActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/WebViewFullActivity;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    .line 112
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_3

    .line 113
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/16 v2, 0x2537

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 122
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const-string v2, "/"

    .line 123
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 124
    array-length v3, v2

    sub-int/2addr v3, v1

    aget-object v2, v2, v3

    .line 126
    :try_start_0
    iget-object v3, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {v3}, Lcom/igrs/freelink/WebViewFullActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v0, v2, v4}, Landroid/provider/MediaStore$Images$Media;->insertImage(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 128
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 131
    :goto_0
    iget-object v2, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {v2}, Lcom/igrs/freelink/WebViewFullActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "file://"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v4, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {v3, v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v2, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 132
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const-string v2, "img_saved"

    invoke-static {v2}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iget-object v0, v0, Lcom/igrs/freelink/WebViewFullActivity;->pd:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iget-object v0, v0, Lcom/igrs/freelink/WebViewFullActivity;->pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    goto :goto_1

    .line 115
    :cond_2
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iget-object v0, v0, Lcom/igrs/freelink/WebViewFullActivity;->pd:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_3

    .line 116
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$3;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iget-object v0, v0, Lcom/igrs/freelink/WebViewFullActivity;->pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 137
    :cond_3
    :goto_1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void
.end method
