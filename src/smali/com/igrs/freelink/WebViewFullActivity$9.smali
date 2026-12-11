.class Lcom/igrs/freelink/WebViewFullActivity$9;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/WebViewFullActivity;->onBackPressed()V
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

    .line 336
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$9;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 340
    iget-object v0, p0, Lcom/igrs/freelink/WebViewFullActivity$9;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/freelink/WebViewFullActivity;->access$202(Lcom/igrs/freelink/WebViewFullActivity;Z)Z

    return-void
.end method
