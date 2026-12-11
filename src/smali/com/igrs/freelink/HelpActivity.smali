.class public Lcom/igrs/freelink/HelpActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HelpActivity.java"


# instance fields
.field private binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-igrs-freelink-HelpActivity(Landroid/view/View;)V
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/igrs/freelink/HelpActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    .line 26
    invoke-virtual {p0}, Lcom/igrs/freelink/HelpActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/HelpActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/HelpActivity$1;-><init>(Lcom/igrs/freelink/HelpActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const p1, 0x7f0b001e

    .line 39
    invoke-static {p0, p1}, Landroidx/databinding/DataBindingUtil;->setContentView(Landroid/app/Activity;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    iput-object p1, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    .line 40
    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    .line 41
    invoke-static {p0}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->topMargin:I

    .line 42
    iget-object v0, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    iget-object p1, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutBottom:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p1}, Landroidx/core/widget/NestedScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    .line 44
    invoke-static {p0}, Lcom/igrs/util/Common;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->bottomMargin:I

    .line 45
    iget-object v0, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutBottom:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v0, p1}, Landroidx/core/widget/NestedScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    iget-object p1, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->imgLeft:Landroid/widget/ImageView;

    new-instance v0, Lcom/igrs/freelink/HelpActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/HelpActivity$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/HelpActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 52
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 53
    iget-object v0, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {v0}, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->unbind()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lcom/igrs/freelink/HelpActivity;->binding:Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    :cond_0
    return-void
.end method
