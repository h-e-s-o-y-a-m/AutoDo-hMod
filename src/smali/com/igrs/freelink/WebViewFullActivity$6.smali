.class Lcom/igrs/freelink/WebViewFullActivity$6;
.super Ljava/lang/Object;
.source "WebViewFullActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/WebViewFullActivity;->ConfirmExit()V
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

    .line 287
    iput-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$6;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 290
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 291
    iget-object p1, p0, Lcom/igrs/freelink/WebViewFullActivity$6;->this$0:Lcom/igrs/freelink/WebViewFullActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/WebViewFullActivity;->finish()V

    return-void
.end method
