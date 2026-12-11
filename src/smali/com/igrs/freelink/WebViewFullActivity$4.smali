.class Lcom/igrs/freelink/WebViewFullActivity$4;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/WebViewFullActivity;->init(Ljava/lang/String;)V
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

    .line 180
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$4;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 185
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 186
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 187
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$4;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/WebViewFullActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
