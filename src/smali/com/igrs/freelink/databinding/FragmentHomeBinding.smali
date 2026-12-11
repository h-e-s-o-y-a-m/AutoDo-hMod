.class public abstract Lcom/igrs/freelink/databinding/FragmentHomeBinding;
.super Landroidx/databinding/ViewDataBinding;
.source "FragmentHomeBinding.java"


# instance fields
.field public final btnConnectionHelp:Landroidx/appcompat/widget/AppCompatTextView;

.field public final btnQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

.field public final btnState:Landroidx/appcompat/widget/AppCompatTextView;

.field public final ivList:Landroidx/appcompat/widget/AppCompatImageView;

.field public final ivState:Landroidx/appcompat/widget/AppCompatImageView;

.field public final layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

.field public final tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

.field public final tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method protected constructor <init>(Ljava/lang/Object;Landroid/view/View;ILandroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/LinearLayoutCompat;Lcom/igrs/freelink/view/CustomMediumTextView;Landroidx/appcompat/widget/AppCompatTextView;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 50
    iput-object p4, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnConnectionHelp:Landroidx/appcompat/widget/AppCompatTextView;

    .line 51
    iput-object p5, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

    .line 52
    iput-object p6, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    .line 53
    iput-object p7, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivList:Landroidx/appcompat/widget/AppCompatImageView;

    .line 54
    iput-object p8, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivState:Landroidx/appcompat/widget/AppCompatImageView;

    .line 55
    iput-object p9, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 56
    iput-object p10, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    .line 57
    iput-object p11, p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 1

    .line 100
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    move-result-object p0

    return-object p0
.end method

.method public static bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0044

    .line 112
    invoke-static {p1, p0, v0}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 1

    .line 82
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 1

    .line 63
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0044

    .line 77
    invoke-static {p0, v0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0b0044

    .line 96
    invoke-static {p0, v2, v0, v1, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    return-object p0
.end method
