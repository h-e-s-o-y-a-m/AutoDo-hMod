.class public Lcom/igrs/dialog/SetPwdDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetPwdDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetPwdDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private isHide:Z

.field private onClickListener:Lcom/igrs/dialog/SetPwdDialog$OnClickListener;

.field private txt_cancel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/igrs/dialog/SetPwdDialog;->isHide:Z

    .line 28
    iput-object p1, p0, Lcom/igrs/dialog/SetPwdDialog;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetPwdDialog$OnClickListener;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/igrs/dialog/SetPwdDialog;->onClickListener:Lcom/igrs/dialog/SetPwdDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 6

    const/4 v0, 0x0

    .line 40
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetPwdDialog;->setCancelable(Z)V

    .line 41
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetPwdDialog;->setCanceledOnTouchOutside(Z)V

    .line 42
    iget-object v0, p0, Lcom/igrs/dialog/SetPwdDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f0800ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 43
    iget-object v1, p0, Lcom/igrs/dialog/SetPwdDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f0800a9

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 47
    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 48
    iget-object v2, p0, Lcom/igrs/dialog/SetPwdDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f080062

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 49
    iget-object v3, p0, Lcom/igrs/dialog/SetPwdDialog;->dialogView:Landroid/view/View;

    const v4, 0x7f080079

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 50
    iget-object v4, p0, Lcom/igrs/dialog/SetPwdDialog;->dialogView:Landroid/view/View;

    const v5, 0x7f08023c

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/igrs/dialog/SetPwdDialog;->txt_cancel:Landroid/widget/TextView;

    .line 51
    new-instance v4, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v1}, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetPwdDialog;Landroid/widget/EditText;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    new-instance v2, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetPwdDialog;Landroid/widget/EditText;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    new-instance v2, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, v1}, Lcom/igrs/dialog/SetPwdDialog$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/dialog/SetPwdDialog;Landroid/widget/ImageView;Landroid/widget/EditText;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    new-instance v0, Lcom/igrs/dialog/SetPwdDialog$1;

    invoke-direct {v0, p0, v1}, Lcom/igrs/dialog/SetPwdDialog$1;-><init>(Lcom/igrs/dialog/SetPwdDialog;Landroid/widget/EditText;)V

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetPwdDialog(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 2

    .line 52
    invoke-virtual {p0}, Lcom/igrs/dialog/SetPwdDialog;->dismiss()V

    .line 53
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p2

    invoke-virtual {p2}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 55
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getPwd()Ljava/lang/String;

    move-result-object p1

    .line 57
    :cond_0
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"cmd\":18,\"password\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 58
    iget-object p1, p0, Lcom/igrs/dialog/SetPwdDialog;->onClickListener:Lcom/igrs/dialog/SetPwdDialog$OnClickListener;

    if-eqz p1, :cond_1

    .line 59
    invoke-interface {p1}, Lcom/igrs/dialog/SetPwdDialog$OnClickListener;->onCancel()V

    :cond_1
    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetPwdDialog(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 2

    .line 63
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 65
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/dialog/SetPwdDialog;->context:Landroid/content/Context;

    const v0, 0x7f0f0124

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    return-void

    .line 68
    :cond_0
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"cmd\":18,\"password\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    .line 69
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/igrs/util/ConfigUtil;->setPwd(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Lcom/igrs/dialog/SetPwdDialog;->dismiss()V

    .line 71
    iget-object p1, p0, Lcom/igrs/dialog/SetPwdDialog;->onClickListener:Lcom/igrs/dialog/SetPwdDialog$OnClickListener;

    if-eqz p1, :cond_1

    .line 72
    invoke-interface {p1}, Lcom/igrs/dialog/SetPwdDialog$OnClickListener;->onSure()V

    :cond_1
    return-void
.end method

.method synthetic lambda$initView$2$com-igrs-dialog-SetPwdDialog(Landroid/widget/ImageView;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1

    .line 76
    iget-boolean p3, p0, Lcom/igrs/dialog/SetPwdDialog;->isHide:Z

    xor-int/lit8 p3, p3, 0x1

    iput-boolean p3, p0, Lcom/igrs/dialog/SetPwdDialog;->isHide:Z

    if-eqz p3, :cond_0

    .line 77
    iget-object p3, p0, Lcom/igrs/dialog/SetPwdDialog;->context:Landroid/content/Context;

    const v0, 0x7f0700d8

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/igrs/dialog/SetPwdDialog;->context:Landroid/content/Context;

    const v0, 0x7f0700c9

    :goto_0
    invoke-virtual {p3, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 78
    iget-boolean p1, p0, Lcom/igrs/dialog/SetPwdDialog;->isHide:Z

    if-eqz p1, :cond_1

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object p1

    :goto_1
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003f

    return v0
.end method

.method public setCancelName(Ljava/lang/String;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/igrs/dialog/SetPwdDialog;->txt_cancel:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetPwdDialog$OnClickListener;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/igrs/dialog/SetPwdDialog;->onClickListener:Lcom/igrs/dialog/SetPwdDialog$OnClickListener;

    return-void
.end method
