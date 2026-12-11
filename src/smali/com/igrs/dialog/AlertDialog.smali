.class public Lcom/igrs/dialog/AlertDialog;
.super Ljava/lang/Object;
.source "AlertDialog.java"


# instance fields
.field ad:Landroidx/appcompat/app/AlertDialog;

.field cancelButton:Landroid/widget/LinearLayout;

.field confirmButton:Landroid/widget/LinearLayout;

.field context:Landroid/content/Context;

.field d_sub_title:Landroid/widget/TextView;

.field layout_fg:Landroid/view/View;

.field titleView:Landroid/widget/TextView;

.field tvCancelButton:Landroid/widget/TextView;

.field tvConfirmButton:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/igrs/dialog/AlertDialog;->context:Landroid/content/Context;

    .line 22
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100462

    invoke-direct {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/dialog/AlertDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    .line 23
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 24
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 25
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x7f0b0027

    invoke-virtual {v0, v1}, Landroid/view/Window;->setContentView(I)V

    const v0, 0x7f080087

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->titleView:Landroid/widget/TextView;

    const v0, 0x7f080102

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->layout_fg:Landroid/view/View;

    const v0, 0x7f080086

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->d_sub_title:Landroid/widget/TextView;

    const v0, 0x7f08020f

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvCancelButton:Landroid/widget/TextView;

    const v0, 0x7f080210

    .line 30
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvConfirmButton:Landroid/widget/TextView;

    const v0, 0x7f080062

    .line 31
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/igrs/dialog/AlertDialog;->cancelButton:Landroid/widget/LinearLayout;

    const v0, 0x7f080079

    .line 32
    invoke-virtual {p1, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    .line 33
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->cancelButton:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/igrs/dialog/AlertDialog$1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/AlertDialog$1;-><init>(Lcom/igrs/dialog/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public set1ConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->layout_fg:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 100
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->cancelButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 101
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvConfirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setCancelButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->cancelButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 60
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvCancelButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->cancelButton:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 85
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvConfirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setConfirmButton_red(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 72
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->tvConfirmButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->confirmButton:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setSubTitle(Ljava/lang/String;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->d_sub_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog;->d_sub_title:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setTitle(I)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->titleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/igrs/dialog/AlertDialog;->titleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
