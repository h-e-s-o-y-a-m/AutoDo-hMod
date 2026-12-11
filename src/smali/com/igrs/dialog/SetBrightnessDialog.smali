.class public Lcom/igrs/dialog/SetBrightnessDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetBrightnessDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private isHide:Z

.field private onClickListener:Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/igrs/dialog/SetBrightnessDialog;->isHide:Z

    .line 27
    iput-object p1, p0, Lcom/igrs/dialog/SetBrightnessDialog;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/igrs/dialog/SetBrightnessDialog;->onClickListener:Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 3

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetBrightnessDialog;->setCancelable(Z)V

    .line 40
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetBrightnessDialog;->setCanceledOnTouchOutside(Z)V

    .line 41
    iget-object v0, p0, Lcom/igrs/dialog/SetBrightnessDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080062

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 42
    iget-object v1, p0, Lcom/igrs/dialog/SetBrightnessDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f080079

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 44
    new-instance v2, Lcom/igrs/dialog/SetBrightnessDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/igrs/dialog/SetBrightnessDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetBrightnessDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    new-instance v0, Lcom/igrs/dialog/SetBrightnessDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetBrightnessDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetBrightnessDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetBrightnessDialog(Landroid/view/View;)V
    .locals 1

    .line 45
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsBrightnessShow(Z)V

    .line 46
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->set_brightness(Z)V

    .line 47
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    const-string v0, "{\"cmd\":19,\"state\":0}"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 48
    invoke-virtual {p0}, Lcom/igrs/dialog/SetBrightnessDialog;->dismiss()V

    .line 49
    iget-object p1, p0, Lcom/igrs/dialog/SetBrightnessDialog;->onClickListener:Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 50
    invoke-interface {p1}, Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;->onCancel()V

    :cond_0
    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetBrightnessDialog(Landroid/view/View;)V
    .locals 1

    .line 54
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsBrightnessShow(Z)V

    .line 55
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->set_brightness(Z)V

    .line 56
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    const-string v0, "{\"cmd\":19,\"state\":1}"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 57
    invoke-virtual {p0}, Lcom/igrs/dialog/SetBrightnessDialog;->dismiss()V

    .line 58
    iget-object p1, p0, Lcom/igrs/dialog/SetBrightnessDialog;->onClickListener:Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 59
    invoke-interface {p1}, Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;->onSure()V

    :cond_0
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003d

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/igrs/dialog/SetBrightnessDialog;->onClickListener:Lcom/igrs/dialog/SetBrightnessDialog$OnClickListener;

    return-void
.end method
