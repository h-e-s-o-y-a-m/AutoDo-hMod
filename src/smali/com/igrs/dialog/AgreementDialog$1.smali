.class Lcom/igrs/dialog/AgreementDialog$1;
.super Landroid/text/style/ClickableSpan;
.source "AgreementDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/dialog/AgreementDialog;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/AgreementDialog;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/AgreementDialog;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/igrs/dialog/AgreementDialog$1;->this$0:Lcom/igrs/dialog/AgreementDialog;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 51
    iget-object p1, p0, Lcom/igrs/dialog/AgreementDialog$1;->this$0:Lcom/igrs/dialog/AgreementDialog;

    invoke-static {p1}, Lcom/igrs/dialog/AgreementDialog;->access$000(Lcom/igrs/dialog/AgreementDialog;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/igrs/dialog/AgreementDialog$1;->this$0:Lcom/igrs/dialog/AgreementDialog;

    invoke-static {v1}, Lcom/igrs/dialog/AgreementDialog;->access$000(Lcom/igrs/dialog/AgreementDialog;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/igrs/dialog/AgreementDialog$1;->this$0:Lcom/igrs/dialog/AgreementDialog;

    .line 52
    invoke-static {v1}, Lcom/igrs/dialog/AgreementDialog;->access$000(Lcom/igrs/dialog/AgreementDialog;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0f00c2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    const-string v2, "file:///android_asset/service_agreement_20230517.html"

    .line 53
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 51
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 62
    iget v0, p1, Landroid/text/TextPaint;->linkColor:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    return-void
.end method
