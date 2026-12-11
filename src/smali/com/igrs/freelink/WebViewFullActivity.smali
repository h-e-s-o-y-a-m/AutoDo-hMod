.class public Lcom/igrs/freelink/WebViewFullActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "WebViewFullActivity.java"


# instance fields
.field private RESOURCES:Ljava/lang/String;

.field private doubleBackToExitPressedOnce:Z

.field exitTime:J

.field protected handler:Landroid/os/Handler;

.field private ivError:Landroid/view/View;

.field private json:Ljava/lang/String;

.field private loadHistoryUrls:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field pd:Landroid/app/ProgressDialog;

.field private size:I

.field private toast:Landroid/widget/Toast;

.field private uuid:Ljava/lang/String;

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->loadHistoryUrls:Ljava/util/ArrayList;

    const-string v0, "http://www.ryibao.com/app"

    .line 53
    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->RESOURCES:Ljava/lang/String;

    const-string v0, ""

    .line 55
    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->uuid:Ljava/lang/String;

    .line 109
    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/WebViewFullActivity$3;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 318
    iput-boolean v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->doubleBackToExitPressedOnce:Z

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/WebViewFullActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/WebViewFullActivity;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/igrs/freelink/WebViewFullActivity;->json:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/igrs/freelink/WebViewFullActivity;Z)Z
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->doubleBackToExitPressedOnce:Z

    return p1
.end method


# virtual methods
.method public ConfirmExit()V
    .locals 3

    .line 284
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "exit"

    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 285
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v1, "exit_q"

    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 286
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 287
    new-instance v1, Lcom/igrs/freelink/WebViewFullActivity$6;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/WebViewFullActivity$6;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    const-string v2, "yes"

    invoke-static {v2}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 294
    new-instance v1, Lcom/igrs/freelink/WebViewFullActivity$7;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/WebViewFullActivity$7;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    const-string v2, "no"

    invoke-static {v2}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 300
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public init(Ljava/lang/String;)V
    .locals 2

    const p1, 0x7f08025b

    .line 153
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/WebViewFullActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    .line 155
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 157
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 159
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 160
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 161
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 166
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 167
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 168
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 169
    iget p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->size:I

    if-eq p1, v0, :cond_0

    .line 170
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/16 v0, 0xc8

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 176
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 177
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 178
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 180
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$4;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/WebViewFullActivity$4;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 190
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$5;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/WebViewFullActivity$5;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method public loadurl(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 304
    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$8;

    invoke-direct {v0, p0, p1, p2}, Lcom/igrs/freelink/WebViewFullActivity$8;-><init>(Lcom/igrs/freelink/WebViewFullActivity;Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/WebViewFullActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 4

    .line 329
    iget-boolean v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->doubleBackToExitPressedOnce:Z

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 331
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 333
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/freelink/WebViewFullActivity;->finish()V

    :cond_1
    const/4 v0, 0x1

    .line 335
    iput-boolean v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->doubleBackToExitPressedOnce:Z

    .line 336
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/igrs/freelink/WebViewFullActivity$9;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/WebViewFullActivity$9;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 343
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->toast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 61
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    const p1, 0x7f0b0026

    .line 63
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/WebViewFullActivity;->setContentView(I)V

    .line 64
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    const v0, 0x7f0f012e

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/WebViewFullActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->toast:Landroid/widget/Toast;

    .line 65
    invoke-virtual {p0}, Lcom/igrs/freelink/WebViewFullActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "size"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->size:I

    .line 66
    invoke-virtual {p0}, Lcom/igrs/freelink/WebViewFullActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 67
    invoke-virtual {p0}, Lcom/igrs/freelink/WebViewFullActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->json:Ljava/lang/String;

    .line 69
    invoke-virtual {p0}, Lcom/igrs/freelink/WebViewFullActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0801f6

    .line 70
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/WebViewFullActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/igrs/freelink/view/TitleView;

    .line 71
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 72
    invoke-virtual {v1, v0}, Lcom/igrs/freelink/view/TitleView;->setTitle(Ljava/lang/String;)V

    .line 75
    :cond_0
    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/WebViewFullActivity$1;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    const v2, 0x7f0700c7

    invoke-virtual {v1, v2, v0}, Lcom/igrs/freelink/view/TitleView;->setTitleLeftImg(ILandroid/view/View$OnClickListener;)V

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "url:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "json:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/freelink/WebViewFullActivity;->json:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const v0, 0x7f080240

    .line 86
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/WebViewFullActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->ivError:Landroid/view/View;

    .line 87
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/WebViewFullActivity;->init(Ljava/lang/String;)V

    .line 88
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->ivError:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 92
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0, v0, p1}, Lcom/igrs/freelink/WebViewFullActivity;->loadurl(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->loadHistoryUrls:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    new-instance v0, Lcom/igrs/freelink/WebViewFullActivity$2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/WebViewFullActivity$2;-><init>(Lcom/igrs/freelink/WebViewFullActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 322
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->doubleBackToExitPressedOnce:Z

    .line 324
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "javascript:getmodulemcrecordinfo()"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    const-string p1, "http:"

    .line 142
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "https:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 144
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity;->loadHistoryUrls:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
