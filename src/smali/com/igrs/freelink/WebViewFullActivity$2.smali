.class Lcom/igrs/freelink/WebViewFullActivity$2;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/WebViewFullActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 95
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$2;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 99
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 100
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 101
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 102
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$2;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/WebViewFullActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
