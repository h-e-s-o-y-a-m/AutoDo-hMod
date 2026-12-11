.class public Lcom/igrs/dialog/SetMoonDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetMoonDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetMoonDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private isHide:Z

.field private onClickListener:Lcom/igrs/dialog/SetMoonDialog$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 20
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/igrs/dialog/SetMoonDialog;->isHide:Z

    .line 21
    iput-object p1, p0, Lcom/igrs/dialog/SetMoonDialog;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetMoonDialog$OnClickListener;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/igrs/dialog/SetMoonDialog;->onClickListener:Lcom/igrs/dialog/SetMoonDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 6

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetMoonDialog;->setCancelable(Z)V

    .line 35
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetMoonDialog;->setCanceledOnTouchOutside(Z)V

    .line 36
    iget-object v0, p0, Lcom/igrs/dialog/SetMoonDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080062

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 37
    iget-object v1, p0, Lcom/igrs/dialog/SetMoonDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f080079

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 38
    iget-object v2, p0, Lcom/igrs/dialog/SetMoonDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f0800ec

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 39
    iget-object v3, p0, Lcom/igrs/dialog/SetMoonDialog;->dialogView:Landroid/view/View;

    const v4, 0x7f080220

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 40
    iget-object v4, p0, Lcom/igrs/dialog/SetMoonDialog;->context:Landroid/content/Context;

    const v5, 0x7f0700d2

    invoke-virtual {v4, v5}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 41
    iget-object v2, p0, Lcom/igrs/dialog/SetMoonDialog;->context:Landroid/content/Context;

    const v4, 0x7f0f0101

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    new-instance v2, Lcom/igrs/dialog/SetMoonDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/igrs/dialog/SetMoonDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetMoonDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    new-instance v0, Lcom/igrs/dialog/SetMoonDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetMoonDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetMoonDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetMoonDialog(Landroid/view/View;)V
    .locals 1

    .line 43
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsMoonShow(Z)V

    const/4 p1, 0x0

    .line 44
    invoke-static {p1}, Lcom/igrs/common/AppConfigure;->set_moon(Z)V

    .line 45
    invoke-virtual {p0}, Lcom/igrs/dialog/SetMoonDialog;->dismiss()V

    .line 46
    iget-object p1, p0, Lcom/igrs/dialog/SetMoonDialog;->onClickListener:Lcom/igrs/dialog/SetMoonDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 47
    invoke-interface {p1}, Lcom/igrs/dialog/SetMoonDialog$OnClickListener;->onCancel()V

    :cond_0
    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetMoonDialog(Landroid/view/View;)V
    .locals 1

    .line 51
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsMoonShow(Z)V

    .line 52
    invoke-static {v0}, Lcom/igrs/common/AppConfigure;->set_moon(Z)V

    .line 53
    invoke-virtual {p0}, Lcom/igrs/dialog/SetMoonDialog;->dismiss()V

    .line 54
    iget-object p1, p0, Lcom/igrs/dialog/SetMoonDialog;->onClickListener:Lcom/igrs/dialog/SetMoonDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 55
    invoke-interface {p1}, Lcom/igrs/dialog/SetMoonDialog$OnClickListener;->onSure()V

    :cond_0
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003d

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetMoonDialog$OnClickListener;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/igrs/dialog/SetMoonDialog;->onClickListener:Lcom/igrs/dialog/SetMoonDialog$OnClickListener;

    return-void
.end method
