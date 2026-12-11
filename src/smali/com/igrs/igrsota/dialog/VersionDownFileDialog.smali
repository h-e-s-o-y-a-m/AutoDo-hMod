.class public Lcom/igrs/igrsota/dialog/VersionDownFileDialog;
.super Ljava/lang/Object;
.source "VersionDownFileDialog.java"


# instance fields
.field ad:Landroidx/appcompat/app/AlertDialog;

.field cancelButton:Landroid/widget/TextView;

.field confirmButton:Landroid/widget/TextView;

.field context:Landroid/content/Context;

.field fg_version:Landroid/view/View;

.field progressBar:Landroid/widget/ProgressBar;

.field txt_down_progress:Landroid/widget/TextView;

.field txt_show:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->context:Landroid/content/Context;

    .line 31
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    sget v1, Lcom/igrs/igrsota/R$style;->dialog:I

    invoke-direct {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    .line 33
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 34
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 35
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lcom/igrs/igrsota/R$layout;->dialog_download:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setContentView(I)V

    .line 36
    sget v0, Lcom/igrs/igrsota/R$id;->progressBar:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->progressBar:Landroid/widget/ProgressBar;

    .line 37
    sget v0, Lcom/igrs/igrsota/R$id;->cancelButton:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    .line 38
    sget v0, Lcom/igrs/igrsota/R$id;->confirmButton:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->confirmButton:Landroid/widget/TextView;

    .line 39
    sget v0, Lcom/igrs/igrsota/R$id;->txt_show:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->txt_show:Landroid/widget/TextView;

    .line 40
    sget v0, Lcom/igrs/igrsota/R$id;->txt_down_progress:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->txt_down_progress:Landroid/widget/TextView;

    .line 41
    sget v0, Lcom/igrs/igrsota/R$id;->fg_version:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->fg_version:Landroid/view/View;

    .line 43
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 44
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->fg_version:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 80
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 92
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->fg_version:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 94
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->confirmButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->fg_version:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->confirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 100
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->confirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->confirmButton:Landroid/widget/TextView;

    new-instance v0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog$1;

    invoke-direct {v0, p0, p2}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog$1;-><init>(Lcom/igrs/igrsota/dialog/VersionDownFileDialog;Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setProgress(I)V
    .locals 2

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setProgress->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->i(Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public update(ID)V
    .locals 4

    const-string v0, " \u4e0b\u8f7d\u8fdb\u5ea6 ---------- totalByte="

    .line 49
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 53
    div-int/lit16 v0, p1, 0x400

    div-int/lit16 v0, v0, 0x400

    int-to-double v0, v0

    cmpg-double v0, v0, p2

    if-gtz v0, :cond_0

    .line 54
    div-int/lit16 v0, p1, 0x400

    div-int/lit16 v0, v0, 0x400

    int-to-double v0, v0

    div-double/2addr v0, p2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 56
    :goto_0
    iget-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 57
    iget-object v1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->txt_show:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 p1, p1, 0x400

    div-int/lit16 p1, p1, 0x400

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "MB /"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " MB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object p1, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->txt_down_progress:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "%"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 63
    :catch_0
    invoke-static {}, Lcom/igrs/igrsota/util/ToastUtil;->getInstance()Lcom/igrs/igrsota/util/ToastUtil;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->context:Landroid/content/Context;

    sget p3, Lcom/igrs/igrsota/R$string;->download_apk_failed:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/igrs/igrsota/util/ToastUtil;->showShort(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {p0}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->dismiss()V

    :goto_1
    return-void
.end method
