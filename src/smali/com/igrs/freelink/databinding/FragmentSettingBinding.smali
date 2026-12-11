.class public abstract Lcom/igrs/freelink/databinding/FragmentSettingBinding;
.super Landroidx/databinding/ViewDataBinding;
.source "FragmentSettingBinding.java"


# instance fields
.field public final layoutCarInfo:Landroid/widget/ImageView;

.field public final tvAbout:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvFAQ:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvVin:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method protected constructor <init>(Ljava/lang/Object;Landroid/view/View;ILandroid/widget/ImageView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 40
    iput-object p4, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->layoutCarInfo:Landroid/widget/ImageView;

    .line 41
    iput-object p5, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvAbout:Landroidx/appcompat/widget/AppCompatTextView;

    .line 42
    iput-object p6, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvFAQ:Landroidx/appcompat/widget/AppCompatTextView;

    .line 43
    iput-object p7, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

    .line 44
    iput-object p8, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvTitle:Landroidx/appcompat/widget/AppCompatTextView;

    .line 45
    iput-object p9, p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->tvVin:Landroidx/appcompat/widget/AppCompatTextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 1

    .line 88
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    move-result-object p0

    return-object p0
.end method

.method public static bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0045

    .line 100
    invoke-static {p1, p0, v0}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 1

    .line 70
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 1

    .line 51
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/igrs/freelink/databinding/FragmentSettingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0045

    .line 65
    invoke-static {p0, v0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/FragmentSettingBinding;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0b0045

    .line 84
    invoke-static {p0, v2, v0, v1, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/FragmentSettingBinding;

    return-object p0
.end method
