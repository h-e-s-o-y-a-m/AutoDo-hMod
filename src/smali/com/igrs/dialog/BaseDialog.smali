.class public abstract Lcom/igrs/dialog/BaseDialog;
.super Landroid/app/Dialog;
.source "BaseDialog.java"


# instance fields
.field private clickable:Z

.field protected dialogView:Landroid/view/View;

.field protected params:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f100462

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 28
    invoke-direct {p0}, Lcom/igrs/dialog/BaseDialog;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->provideViewId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->dialogView:Landroid/view/View;

    .line 40
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/BaseDialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public static showSoftInputFromWindow(Landroid/app/Activity;Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x1

    .line 57
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 58
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 59
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 60
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Landroid/view/Window;->setSoftInputMode(I)V

    return-void
.end method


# virtual methods
.method public bottom()Lcom/igrs/dialog/BaseDialog;
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x50

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 102
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object p0
.end method

.method public dismiss()V
    .locals 0

    .line 139
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method protected dismissLoading()V
    .locals 0

    return-void
.end method

.method public fullHeight()Lcom/igrs/dialog/BaseDialog;
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 85
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 88
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object p0
.end method

.method public fullWidth()Lcom/igrs/dialog/BaseDialog;
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 71
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 74
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object p0
.end method

.method protected abstract initView()V
.end method

.method public leftTop()Lcom/igrs/dialog/BaseDialog;
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 127
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 130
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->initView()V

    return-void
.end method

.method protected abstract provideViewId()I
.end method

.method public rightTop()Lcom/igrs/dialog/BaseDialog;
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 113
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x35

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 116
    invoke-virtual {p0}, Lcom/igrs/dialog/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/dialog/BaseDialog;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-object p0
.end method

.method protected showLoading(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
