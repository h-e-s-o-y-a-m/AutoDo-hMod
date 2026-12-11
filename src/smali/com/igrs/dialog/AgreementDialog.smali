.class public Lcom/igrs/dialog/AgreementDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "AgreementDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/AgreementDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private onClickListener:Lcom/igrs/dialog/AgreementDialog$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p1, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/dialog/AgreementDialog;)Landroid/content/Context;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/AgreementDialog$OnClickListener;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/igrs/dialog/AgreementDialog;->onClickListener:Lcom/igrs/dialog/AgreementDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 12

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/AgreementDialog;->setCancelable(Z)V

    .line 38
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/AgreementDialog;->setCanceledOnTouchOutside(Z)V

    .line 39
    iget-object v1, p0, Lcom/igrs/dialog/AgreementDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f080062

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 40
    iget-object v2, p0, Lcom/igrs/dialog/AgreementDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f080079

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 42
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 44
    iget-object v4, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    const v5, 0x7f050030

    invoke-virtual {v4, v5}, Landroid/content/Context;->getColor(I)I

    move-result v4

    .line 48
    new-instance v5, Lcom/igrs/dialog/AgreementDialog$1;

    invoke-direct {v5, p0}, Lcom/igrs/dialog/AgreementDialog$1;-><init>(Lcom/igrs/dialog/AgreementDialog;)V

    .line 68
    new-instance v6, Lcom/igrs/dialog/AgreementDialog$2;

    invoke-direct {v6, p0}, Lcom/igrs/dialog/AgreementDialog$2;-><init>(Lcom/igrs/dialog/AgreementDialog;)V

    .line 84
    iget-object v7, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    const v8, 0x7f0f012f

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    const v10, 0x7f0f001d

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v0

    iget-object v0, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    const v9, 0x7f0f00c2

    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x1

    aput-object v0, v8, v10

    iget-object v0, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    const v10, 0x7f0f00c3

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x2

    aput-object v0, v8, v11

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 85
    iget-object v7, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 86
    iget-object v8, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, v7

    .line 87
    iget-object v9, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 88
    iget-object v11, p0, Lcom/igrs/dialog/AgreementDialog;->context:Landroid/content/Context;

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v9

    .line 90
    invoke-virtual {v3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v0, 0x21

    .line 91
    invoke-virtual {v3, v5, v7, v8, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 92
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v5, v7, v8, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 93
    invoke-virtual {v3, v6, v9, v10, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 94
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v5, v9, v10, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const v0, 0x7f080239

    .line 96
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/AgreementDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 98
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 99
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    new-instance v0, Lcom/igrs/dialog/AgreementDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/AgreementDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/AgreementDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    new-instance v0, Lcom/igrs/dialog/AgreementDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/AgreementDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/AgreementDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-AgreementDialog(Landroid/view/View;)V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/igrs/dialog/AgreementDialog;->dismiss()V

    .line 104
    iget-object p1, p0, Lcom/igrs/dialog/AgreementDialog;->onClickListener:Lcom/igrs/dialog/AgreementDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 105
    invoke-interface {p1}, Lcom/igrs/dialog/AgreementDialog$OnClickListener;->onCancel()V

    :cond_0
    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-AgreementDialog(Landroid/view/View;)V
    .locals 0

    .line 109
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->setIdentification()V

    .line 110
    invoke-virtual {p0}, Lcom/igrs/dialog/AgreementDialog;->dismiss()V

    .line 111
    iget-object p1, p0, Lcom/igrs/dialog/AgreementDialog;->onClickListener:Lcom/igrs/dialog/AgreementDialog$OnClickListener;

    if-eqz p1, :cond_0

    .line 112
    invoke-interface {p1}, Lcom/igrs/dialog/AgreementDialog$OnClickListener;->onSure()V

    :cond_0
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b0038

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/AgreementDialog$OnClickListener;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/igrs/dialog/AgreementDialog;->onClickListener:Lcom/igrs/dialog/AgreementDialog$OnClickListener;

    return-void
.end method
