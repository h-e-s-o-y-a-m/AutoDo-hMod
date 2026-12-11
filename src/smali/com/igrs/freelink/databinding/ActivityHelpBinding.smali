.class public abstract Lcom/igrs/freelink/databinding/ActivityHelpBinding;
.super Landroidx/databinding/ViewDataBinding;
.source "ActivityHelpBinding.java"


# instance fields
.field public final imgLeft:Landroid/widget/ImageView;

.field public final ivNo1:Landroidx/appcompat/widget/AppCompatImageView;

.field public final ivNo2:Landroidx/appcompat/widget/AppCompatImageView;

.field public final ivNo3:Landroidx/appcompat/widget/AppCompatImageView;

.field public final layoutBottom:Landroidx/core/widget/NestedScrollView;

.field public final layoutTitle:Landroid/widget/RelativeLayout;

.field public final llNo1:Landroidx/appcompat/widget/LinearLayoutCompat;

.field public final llNo2:Landroidx/appcompat/widget/LinearLayoutCompat;

.field public final llNo3:Landroidx/appcompat/widget/LinearLayoutCompat;

.field public final tvNo1:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvNo2:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvNo3:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method protected constructor <init>(Ljava/lang/Object;Landroid/view/View;ILandroid/widget/ImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/core/widget/NestedScrollView;Landroid/widget/RelativeLayout;Landroidx/appcompat/widget/LinearLayoutCompat;Landroidx/appcompat/widget/LinearLayoutCompat;Landroidx/appcompat/widget/LinearLayoutCompat;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 64
    iput-object p4, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->imgLeft:Landroid/widget/ImageView;

    .line 65
    iput-object p5, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->ivNo1:Landroidx/appcompat/widget/AppCompatImageView;

    .line 66
    iput-object p6, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->ivNo2:Landroidx/appcompat/widget/AppCompatImageView;

    .line 67
    iput-object p7, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->ivNo3:Landroidx/appcompat/widget/AppCompatImageView;

    .line 68
    iput-object p8, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutBottom:Landroidx/core/widget/NestedScrollView;

    .line 69
    iput-object p9, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    .line 70
    iput-object p10, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->llNo1:Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 71
    iput-object p11, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->llNo2:Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 72
    iput-object p12, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->llNo3:Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 73
    iput-object p13, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->tvNo1:Landroidx/appcompat/widget/AppCompatTextView;

    .line 74
    iput-object p14, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->tvNo2:Landroidx/appcompat/widget/AppCompatTextView;

    .line 75
    iput-object p15, p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->tvNo3:Landroidx/appcompat/widget/AppCompatTextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 1

    .line 118
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    move-result-object p0

    return-object p0
.end method

.method public static bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b001e

    .line 130
    invoke-static {p1, p0, v0}, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 1

    .line 100
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 1

    .line 81
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/igrs/freelink/databinding/ActivityHelpBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b001e

    .line 95
    invoke-static {p0, v0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityHelpBinding;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0b001e

    .line 114
    invoke-static {p0, v2, v0, v1, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityHelpBinding;

    return-object p0
.end method
