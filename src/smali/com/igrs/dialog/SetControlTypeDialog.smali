.class public Lcom/igrs/dialog/SetControlTypeDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetControlTypeDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private controlType:I

.field private ivHotConnect:Landroid/widget/ImageView;

.field private ivWlanConnect:Landroid/widget/ImageView;

.field private onClickListener:Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;

.field private txt_cancel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 20
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    .line 29
    iput v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    .line 21
    iput-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->onClickListener:Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 8

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetControlTypeDialog;->setCancelable(Z)V

    .line 37
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetControlTypeDialog;->setCanceledOnTouchOutside(Z)V

    .line 38
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f0800f5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivWlanConnect:Landroid/widget/ImageView;

    .line 39
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f0800eb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivHotConnect:Landroid/widget/ImageView;

    .line 40
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080113

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 41
    iget-object v1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f080118

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 42
    iget-object v2, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f080062

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 43
    iget-object v3, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v4, 0x7f080079

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 44
    iget-object v4, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v5, 0x7f080235

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 45
    iget-object v5, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v6, 0x7f08021c

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 46
    iget-object v6, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v7, 0x7f08021d

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f0f00f0

    .line 47
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(I)V

    const v4, 0x7f0f0125

    .line 48
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(I)V

    const v4, 0x7f0f0106

    .line 49
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(I)V

    .line 50
    iget-object v4, p0, Lcom/igrs/dialog/SetControlTypeDialog;->dialogView:Landroid/view/View;

    const v5, 0x7f08023c

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/igrs/dialog/SetControlTypeDialog;->txt_cancel:Landroid/widget/TextView;

    .line 52
    new-instance v4, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetControlTypeDialog;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    new-instance v1, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetControlTypeDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    new-instance v0, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/dialog/SetControlTypeDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    new-instance v0, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetControlTypeDialog$$ExternalSyntheticLambda3;-><init>(Lcom/igrs/dialog/SetControlTypeDialog;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetControlTypeDialog(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x2

    .line 53
    iput p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    .line 54
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivHotConnect:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 55
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivWlanConnect:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetControlTypeDialog(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x3

    .line 58
    iput p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    .line 59
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivHotConnect:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 60
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivWlanConnect:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$initView$2$com-igrs-dialog-SetControlTypeDialog(Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/igrs/dialog/SetControlTypeDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$initView$3$com-igrs-dialog-SetControlTypeDialog(Landroid/view/View;)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/igrs/dialog/SetControlTypeDialog;->dismiss()V

    .line 68
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    iget v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setControlType(I)V

    .line 70
    iget p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 71
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->context:Landroid/content/Context;

    const v0, 0x7f0f0106

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 73
    iget-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->context:Landroid/content/Context;

    const v0, 0x7f0f0125

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 75
    :goto_0
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->onClickListener:Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;

    if-eqz v0, :cond_2

    .line 76
    invoke-interface {v0, p1}, Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;->onSure(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003e

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/igrs/dialog/SetControlTypeDialog;->onClickListener:Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;

    return-void
.end method

.method public show()V
    .locals 4

    .line 83
    invoke-super {p0}, Lcom/igrs/dialog/BaseDialog;->show()V

    .line 84
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getControlType()I

    move-result v0

    iput v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->controlType:I

    const/4 v1, 0x3

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 86
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivHotConnect:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivWlanConnect:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 89
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivHotConnect:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lcom/igrs/dialog/SetControlTypeDialog;->ivWlanConnect:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
