.class public Lcom/igrs/dialog/SetFinishDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "SetFinishDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/SetFinishDialog$OnClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Landroid/os/Handler;

.field private isHot:Z

.field private onClickListener:Lcom/igrs/dialog/SetFinishDialog$OnClickListener;

.field private txt_cancel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 23
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/igrs/dialog/SetFinishDialog;->isHot:Z

    .line 53
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/dialog/SetFinishDialog$1;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/SetFinishDialog$1;-><init>(Lcom/igrs/dialog/SetFinishDialog;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/dialog/SetFinishDialog;->handler:Landroid/os/Handler;

    .line 24
    iput-object p1, p0, Lcom/igrs/dialog/SetFinishDialog;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/dialog/SetFinishDialog;)Landroid/os/Handler;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/dialog/SetFinishDialog;->handler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public getOnClickListener()Lcom/igrs/dialog/SetFinishDialog$OnClickListener;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/igrs/dialog/SetFinishDialog;->onClickListener:Lcom/igrs/dialog/SetFinishDialog$OnClickListener;

    return-object v0
.end method

.method protected initView()V
    .locals 4

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetFinishDialog;->setCancelable(Z)V

    .line 37
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/SetFinishDialog;->setCanceledOnTouchOutside(Z)V

    .line 38
    iget-object v0, p0, Lcom/igrs/dialog/SetFinishDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080062

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 39
    iget-object v1, p0, Lcom/igrs/dialog/SetFinishDialog;->dialogView:Landroid/view/View;

    const v2, 0x7f080079

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 40
    iget-object v2, p0, Lcom/igrs/dialog/SetFinishDialog;->dialogView:Landroid/view/View;

    const v3, 0x7f08023c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/igrs/dialog/SetFinishDialog;->txt_cancel:Landroid/widget/TextView;

    .line 41
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v2

    iput-boolean v2, p0, Lcom/igrs/dialog/SetFinishDialog;->isHot:Z

    .line 44
    new-instance v2, Lcom/igrs/dialog/SetFinishDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/igrs/dialog/SetFinishDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/SetFinishDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    new-instance v0, Lcom/igrs/dialog/SetFinishDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/SetFinishDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/SetFinishDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$initView$0$com-igrs-dialog-SetFinishDialog(Landroid/view/View;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/igrs/dialog/SetFinishDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$initView$1$com-igrs-dialog-SetFinishDialog(Landroid/view/View;)V
    .locals 3

    .line 48
    iget-object p1, p0, Lcom/igrs/dialog/SetFinishDialog;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 49
    invoke-virtual {p0}, Lcom/igrs/dialog/SetFinishDialog;->dismiss()V

    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003a

    return v0
.end method

.method public setOnClickListener(Lcom/igrs/dialog/SetFinishDialog$OnClickListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/igrs/dialog/SetFinishDialog;->onClickListener:Lcom/igrs/dialog/SetFinishDialog$OnClickListener;

    return-void
.end method
