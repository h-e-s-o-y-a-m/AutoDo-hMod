.class public abstract Lcom/igrs/freelink/databinding/ActivityReportBinding;
.super Landroidx/databinding/ViewDataBinding;
.source "ActivityReportBinding.java"


# instance fields
.field public final btnBack:Landroidx/appcompat/widget/AppCompatImageView;

.field public final ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

.field public final layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

.field public final layoutTitle:Landroid/widget/RelativeLayout;

.field public final tvAverageOilP:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvAverageOilPUnits:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvAverageSpeed:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvAverageSpeedUnits:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvElapsedTime:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvElapsedTimeUnits:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvMile:Landroidx/appcompat/widget/AppCompatTextView;

.field public final tvMileUnits:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method protected constructor <init>(Ljava/lang/Object;Landroid/view/View;ILandroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroidx/appcompat/widget/LinearLayoutCompat;Landroid/widget/RelativeLayout;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;Landroidx/appcompat/widget/AppCompatTextView;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 64
    iput-object p4, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->btnBack:Landroidx/appcompat/widget/AppCompatImageView;

    .line 65
    iput-object p5, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->ivCarModel:Landroidx/appcompat/widget/AppCompatImageView;

    .line 66
    iput-object p6, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 67
    iput-object p7, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->layoutTitle:Landroid/widget/RelativeLayout;

    .line 68
    iput-object p8, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageOilP:Landroidx/appcompat/widget/AppCompatTextView;

    .line 69
    iput-object p9, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageOilPUnits:Landroidx/appcompat/widget/AppCompatTextView;

    .line 70
    iput-object p10, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageSpeed:Landroidx/appcompat/widget/AppCompatTextView;

    .line 71
    iput-object p11, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvAverageSpeedUnits:Landroidx/appcompat/widget/AppCompatTextView;

    .line 72
    iput-object p12, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvElapsedTime:Landroidx/appcompat/widget/AppCompatTextView;

    .line 73
    iput-object p13, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvElapsedTimeUnits:Landroidx/appcompat/widget/AppCompatTextView;

    .line 74
    iput-object p14, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvMile:Landroidx/appcompat/widget/AppCompatTextView;

    .line 75
    iput-object p15, p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;->tvMileUnits:Landroidx/appcompat/widget/AppCompatTextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 1

    .line 118
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/ActivityReportBinding;->bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;

    move-result-object p0

    return-object p0
.end method

.method public static bind(Landroid/view/View;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0022

    .line 130
    invoke-static {p1, p0, v0}, Lcom/igrs/freelink/databinding/ActivityReportBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 1

    .line 100
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/freelink/databinding/ActivityReportBinding;->inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 1

    .line 81
    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/igrs/freelink/databinding/ActivityReportBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;ZLjava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x7f0b0022

    .line 95
    invoke-static {p0, v0, p1, p2, p3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Ljava/lang/Object;)Lcom/igrs/freelink/databinding/ActivityReportBinding;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0b0022

    .line 114
    invoke-static {p0, v2, v0, v1, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/databinding/ActivityReportBinding;

    return-object p0
.end method
