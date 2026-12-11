.class Lcom/igrs/freelink/WebViewFullActivity$8;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/WebViewFullActivity;->loadurl(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/WebViewFullActivity;

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$view:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/WebViewFullActivity;Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 304
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iput-object p2, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$view:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    iget-object v0, v0, Lcom/igrs/freelink/WebViewFullActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 308
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-static {v0}, Lcom/igrs/freelink/WebViewFullActivity;->access$100(Lcom/igrs/freelink/WebViewFullActivity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 309
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$view:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_1

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$view:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->val$url:Ljava/lang/String;

    iget-object v2, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-static {v2}, Lcom/igrs/freelink/WebViewFullActivity;->access$100(Lcom/igrs/freelink/WebViewFullActivity;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/igrs/freelink/WebViewFullActivity$8;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-static {v2}, Lcom/igrs/freelink/WebViewFullActivity;->access$100(Lcom/igrs/freelink/WebViewFullActivity;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->postUrl(Ljava/lang/String;[B)V

    :goto_1
    return-void
.end method
