.class public Lcom/igrs/igrsota/dialog/VersionDialog;
.super Ljava/lang/Object;
.source "VersionDialog.java"


# instance fields
.field ad:Landroidx/appcompat/app/AlertDialog;

.field cancelButton:Landroid/widget/TextView;

.field confirmButton:Landroid/widget/TextView;

.field context:Landroid/content/Context;

.field txt_version_code:Landroid/widget/TextView;

.field txt_version_code_new:Landroid/widget/TextView;

.field txt_version_des:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/igrs/igrsota/entity/VersionData;)V
    .locals 5

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->context:Landroid/content/Context;

    .line 23
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    sget v1, Lcom/igrs/igrsota/R$style;->dialog:I

    invoke-direct {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    .line 24
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 25
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    sget v2, Lcom/igrs/igrsota/R$layout;->dialog_version:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    .line 28
    sget v1, Lcom/igrs/igrsota/R$id;->txt_version_code:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_code:Landroid/widget/TextView;

    .line 29
    sget v1, Lcom/igrs/igrsota/R$id;->txt_version_code_new:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_code_new:Landroid/widget/TextView;

    .line 30
    sget v1, Lcom/igrs/igrsota/R$id;->txt_version_des:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_des:Landroid/widget/TextView;

    .line 32
    sget v1, Lcom/igrs/igrsota/R$id;->cancelButton:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    .line 33
    sget v1, Lcom/igrs/igrsota/R$id;->confirmButton:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->confirmButton:Landroid/widget/TextView;

    .line 35
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 36
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/igrsota/dialog/VersionDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/igrs/igrsota/dialog/VersionDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/igrsota/dialog/VersionDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "currentVersionName:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",versionData.versionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p3, Lcom/igrs/igrsota/entity/VersionData;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->i(Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_code:Landroid/widget/TextView;

    sget v1, Lcom/igrs/igrsota/R$string;->current_version:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    iget-object p2, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_code_new:Landroid/widget/TextView;

    sget v0, Lcom/igrs/igrsota/R$string;->find_new_version:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    iget-object v1, p3, Lcom/igrs/igrsota/entity/VersionData;->versionName:Ljava/lang/String;

    aput-object v1, v0, v4

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->txt_version_des:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/igrs/igrsota/entity/VersionData;->description:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$new$0$com-igrs-igrsota-dialog-VersionDialog(Landroid/view/View;)V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/igrs/igrsota/dialog/VersionDialog;->dismiss()V

    return-void
.end method

.method public setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 56
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->confirmButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 69
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->confirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDialog;->confirmButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
