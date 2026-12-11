.class public Lcom/igrs/dialog/HelpDialog;
.super Lcom/igrs/dialog/BaseDialog;
.source "HelpDialog.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private llLastStep:Landroid/widget/LinearLayout;

.field private onISeeClickListener:Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;

.field private point:I

.field private tvNext:Landroid/widget/TextView;

.field private viewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private vpHelp:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Lcom/igrs/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/igrs/dialog/HelpDialog;->point:I

    .line 35
    iput-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    return-void
.end method

.method private initViewPager()V
    .locals 6

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 58
    iget-object v2, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v3, 0x7f0b0049

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 59
    iget-object v3, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 61
    :cond_0
    iget-object v1, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    new-instance v2, Lcom/igrs/freelink/adapter/GuidePageAdapter;

    iget-object v3, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-direct {v2, v3}, Lcom/igrs/freelink/adapter/GuidePageAdapter;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 62
    iget-object v1, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    iget-object v2, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 63
    iget-object v1, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 64
    iget-object v1, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v3, 0x7f0f010c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "1/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private onViewItem()V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/dialog/HelpDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/HelpDialog$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/dialog/HelpDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/igrs/dialog/HelpDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/HelpDialog$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/dialog/HelpDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected initView()V
    .locals 2

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, v0}, Lcom/igrs/dialog/HelpDialog;->setCancelable(Z)V

    .line 46
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f08025a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    .line 47
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080114

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 48
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 49
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->dialogView:Landroid/view/View;

    const v1, 0x7f080221

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    .line 50
    invoke-direct {p0}, Lcom/igrs/dialog/HelpDialog;->initViewPager()V

    .line 51
    invoke-direct {p0}, Lcom/igrs/dialog/HelpDialog;->onViewItem()V

    return-void
.end method

.method synthetic lambda$onViewItem$0$com-igrs-dialog-HelpDialog(Landroid/view/View;)V
    .locals 1

    .line 70
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "HelpDialog tvNext position="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/dialog/HelpDialog;->point:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 71
    iget p1, p0, Lcom/igrs/dialog/HelpDialog;->point:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/igrs/dialog/HelpDialog;->dismiss()V

    .line 73
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->onISeeClickListener:Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;

    if-eqz p1, :cond_1

    .line 74
    invoke-interface {p1}, Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;->onISeeClick()V

    goto :goto_0

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onViewItem$1$com-igrs-dialog-HelpDialog(Landroid/view/View;)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->vpHelp:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Lcom/igrs/dialog/HelpDialog;->point:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 13

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HelpDialog position="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 93
    iput p1, p0, Lcom/igrs/dialog/HelpDialog;->point:I

    .line 94
    iget-object v0, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const v1, 0x7f0800e9

    .line 95
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f08021a

    .line 96
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f080219

    .line 97
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f080211

    .line 98
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f080212

    .line 99
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v5, 0x8

    const-string v6, "/"

    const v7, 0x7f0f010c

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz p1, :cond_3

    const/4 v10, 0x4

    if-eq p1, v9, :cond_2

    const/4 v11, 0x2

    if-eq p1, v11, :cond_1

    const/4 v6, 0x3

    if-eq p1, v6, :cond_0

    goto/16 :goto_0

    :cond_0
    const p1, 0x7f0700b4

    .line 130
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 131
    iget-object v6, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 132
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v7, 0x7f0f00ff

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 134
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e9

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f011e

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00ea

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_0

    .line 121
    :cond_1
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 122
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    iget-object v11, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    invoke-virtual {v11, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-array v11, v9, [Ljava/lang/Object;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v9

    invoke-virtual {v12, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v6, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v11, v8

    invoke-static {v7, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0700b3

    .line 123
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 124
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e7

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e6

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e8

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_0

    .line 112
    :cond_2
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 113
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    iget-object v11, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    invoke-virtual {v11, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-array v11, v9, [Ljava/lang/Object;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v9

    invoke-virtual {v12, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v6, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v11, v8

    invoke-static {v7, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0700b2

    .line 114
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 115
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e4

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00dd

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00dc

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v1, v9, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v3, 0x7f0f0107

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 102
    :cond_3
    iget-object v10, p0, Lcom/igrs/dialog/HelpDialog;->llLastStep:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 103
    iget-object v5, p0, Lcom/igrs/dialog/HelpDialog;->tvNext:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    invoke-virtual {v10, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-array v10, v9, [Ljava/lang/Object;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v9

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v6, p0, Lcom/igrs/dialog/HelpDialog;->viewList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v10, v8

    invoke-static {v7, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0700b1

    .line 104
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 105
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e2

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    iget-object p1, p0, Lcom/igrs/dialog/HelpDialog;->context:Landroid/content/Context;

    const v1, 0x7f0f00e3

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method protected provideViewId()I
    .locals 1

    const v0, 0x7f0b003b

    return v0
.end method

.method public setOnISeeClickListener(Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/igrs/dialog/HelpDialog;->onISeeClickListener:Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;

    return-void
.end method
