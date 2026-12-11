.class public Lcom/igrs/freelink/view/TitleView;
.super Landroid/widget/FrameLayout;
.source "TitleView.java"


# instance fields
.field context:Landroid/content/Context;

.field private fg:Landroid/view/View;

.field private mTitle:Landroid/widget/TextView;

.field private title_laytou_left:Landroid/widget/RelativeLayout;

.field private title_laytou_right:Landroid/widget/RelativeLayout;

.field private txt_right:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, p1, v0}, Lcom/igrs/freelink/view/TitleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 98
    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, p1, p2, v0}, Lcom/igrs/freelink/view/TitleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 102
    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 105
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 106
    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    const-string p2, "layout_inflater"

    .line 107
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const p2, 0x7f0b0094

    const/4 p3, 0x1

    .line 108
    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p1, 0x7f0801f7

    .line 109
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/view/TitleView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    const p1, 0x7f0801f8

    .line 110
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/view/TitleView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    const p1, 0x7f0801fa

    .line 111
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/view/TitleView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    const p1, 0x7f0800b5

    .line 112
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/view/TitleView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->fg:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getTxt_right()Landroid/widget/TextView;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->txt_right:Landroid/widget/TextView;

    return-object v0
.end method

.method public setRightVisibility(I)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public setTitle(I)V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 3

    .line 119
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_0

    .line 121
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    # autodofix: 28 символов вместо 12 — русские заголовки не влезали
    const/16 v2, 0x1c

    if-le v0, v2, :cond_0

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "…"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitleLeftClose(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 61
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    invoke-virtual {p0}, Lcom/igrs/freelink/view/TitleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0502fb

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x78

    .line 65
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 66
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 68
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 69
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleLeftImg(ILandroid/view/View$OnClickListener;)V
    .locals 2

    .line 35
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 38
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 39
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 40
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleLeftText(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 48
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    invoke-virtual {p0}, Lcom/igrs/freelink/view/TitleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0502fb

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 52
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 53
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_left:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleOnClick(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleRightImg(ILandroid/view/View$OnClickListener;)V
    .locals 2

    .line 77
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 79
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 80
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 81
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleRightText(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 89
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/TitleView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/freelink/view/TitleView;->txt_right:Landroid/widget/TextView;

    .line 90
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->txt_right:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/view/TitleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0502fb

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 93
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/igrs/freelink/view/TitleView;->txt_right:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 94
    iget-object p1, p0, Lcom/igrs/freelink/view/TitleView;->title_laytou_right:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTxt_right(Landroid/widget/TextView;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/igrs/freelink/view/TitleView;->txt_right:Landroid/widget/TextView;

    return-void
.end method
