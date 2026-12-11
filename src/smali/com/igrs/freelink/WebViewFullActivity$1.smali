.class Lcom/igrs/freelink/WebViewFullActivity$1;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 75
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$1;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 78
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$1;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/WebViewFullActivity;->finish()V

    return-void
.end method
