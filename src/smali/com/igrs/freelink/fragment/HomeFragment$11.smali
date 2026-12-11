.class Lcom/igrs/freelink/fragment/HomeFragment$11;
.super Landroid/text/style/ClickableSpan;
.source "HomeFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment;->setUnconnectedStateView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;)V
    .locals 0

    .line 729
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$11;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 732
    new-instance p1, Lcom/igrs/dialog/AlertDialog;

    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$11;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/igrs/dialog/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 733
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$11;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const v1, 0x7f0f0109

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/AlertDialog;->setTitle(Ljava/lang/String;)V

    .line 734
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$11;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const v1, 0x7f0f0108

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/AlertDialog;->setSubTitle(Ljava/lang/String;)V

    .line 735
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$11;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const v1, 0x7f0f0037

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/fragment/HomeFragment$11$1;

    invoke-direct {v1, p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment$11$1;-><init>(Lcom/igrs/freelink/fragment/HomeFragment$11;Lcom/igrs/dialog/AlertDialog;)V

    invoke-virtual {p1, v0, v1}, Lcom/igrs/dialog/AlertDialog;->set1ConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 747
    iget v0, p1, Landroid/text/TextPaint;->linkColor:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x0

    .line 749
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    return-void
.end method
