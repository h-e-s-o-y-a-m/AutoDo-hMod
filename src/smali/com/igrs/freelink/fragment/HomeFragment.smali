.class public Lcom/igrs/freelink/fragment/HomeFragment;
.super Landroidx/fragment/app/Fragment;
.source "HomeFragment.java"


# instance fields
.field private final ACCESS_FINE_LOCATION:I

.field private PERMISSIONS:[Ljava/lang/String;

.field private final REQUEST_CODE:I

.field private TAG:Ljava/lang/String;

.field private alertDialog:Lcom/igrs/dialog/AlertDialog;

.field private apDialog:Lcom/igrs/dialog/AlertDialog;

.field private binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

.field private btTime:J

.field private errorHandler:Landroid/os/Handler;

.field handler:Landroid/os/Handler;

.field private isCheckStateShow:Z

.field private isConnecting:Z

.field private lastClickTime:J

.field private loadingDialog:Lcom/igrs/dialog/LoadingDialog;

.field private mGpsMonitor:Landroid/database/ContentObserver;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private final minTine:J

.field private p2pRetryCount:I


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 89
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "HomeFragment"

    .line 90
    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    const/16 v0, 0x3e9

    .line 93
    iput v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->ACCESS_FINE_LOCATION:I

    const/16 v0, 0x7b

    .line 96
    iput v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->REQUEST_CODE:I

    const/4 v0, 0x0

    .line 97
    iput-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->isConnecting:Z

    const-wide/16 v1, 0x0

    .line 212
    iput-wide v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    .line 425
    iput v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    .line 426
    new-instance v3, Lcom/igrs/freelink/fragment/HomeFragment$3;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lcom/igrs/freelink/fragment/HomeFragment$3;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x320

    .line 478
    iput-wide v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->minTine:J

    .line 479
    iput-wide v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->lastClickTime:J

    .line 689
    iput-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->isCheckStateShow:Z

    .line 690
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/fragment/HomeFragment$10;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/fragment/HomeFragment$10;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->handler:Landroid/os/Handler;

    .line 808
    new-instance v0, Lcom/igrs/freelink/fragment/HomeFragment$12;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/fragment/HomeFragment$12;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 823
    new-instance v0, Lcom/igrs/freelink/fragment/HomeFragment$13;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment$13;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mGpsMonitor:Landroid/database/ContentObserver;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/dialog/AlertDialog;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/dialog/AlertDialog;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/igrs/freelink/fragment/HomeFragment;Lcom/igrs/dialog/AlertDialog;)Lcom/igrs/dialog/AlertDialog;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/igrs/freelink/fragment/HomeFragment;Z)V
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/igrs/freelink/fragment/HomeFragment;)Landroid/os/Handler;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/freelink/fragment/HomeFragment;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lcom/igrs/freelink/fragment/HomeFragment;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->PERMISSIONS:[Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/igrs/freelink/fragment/HomeFragment;Z)Z
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->checkPrm(Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/igrs/freelink/fragment/HomeFragment;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->showApInfo()V

    return-void
.end method

.method static synthetic access$800(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    return-object p0
.end method

.method static synthetic access$900(Lcom/igrs/freelink/fragment/HomeFragment;)Landroid/location/LocationManager;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method private checkPrm(Z)Z
    .locals 10

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 101
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    if-lt v1, v2, :cond_0

    const-string v4, "android.permission.BLUETOOTH_SCAN"

    const-string v5, "android.permission.BLUETOOTH_CONNECT"

    const-string v6, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v7, "android.permission.ACCESS_FINE_LOCATION"

    const-string v8, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v9, "android.permission.NEARBY_WIFI_DEVICES"

    .line 102
    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->PERMISSIONS:[Ljava/lang/String;

    goto :goto_0

    .line 110
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    if-lt v1, v2, :cond_1

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    const-string v2, "android.permission.BLUETOOTH_ADVERTISE"

    const-string v5, "android.permission.BLUETOOTH_SCAN"

    .line 111
    filled-new-array {v5, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->PERMISSIONS:[Ljava/lang/String;

    goto :goto_0

    .line 119
    :cond_1
    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->PERMISSIONS:[Ljava/lang/String;

    .line 124
    :goto_0
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->PERMISSIONS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v2, :cond_3

    aget-object v6, v1, v5

    .line 125
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    invoke-static {v7, v6}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_2

    .line 126
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 133
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 134
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HomeFragment-------isClick"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 137
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1, v3}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 138
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-static {p1, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    nop

    :cond_4
    return v4

    :cond_5
    const/4 p1, 0x1

    return p1
.end method

.method public static newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/HomeFragment;
    .locals 3

    .line 149
    new-instance v0, Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {v0}, Lcom/igrs/freelink/fragment/HomeFragment;-><init>()V

    .line 150
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "HOME"

    .line 151
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-virtual {v0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private setStateView(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 773
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivState:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const v1, 0x7f0700e5

    if-eq p1, v1, :cond_1

    const v1, 0x7f0700eb

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 777
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0602a6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_1

    .line 775
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060222

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 779
    :goto_1
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivState:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 781
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 782
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/view/CustomMediumTextView;->setVisibility(I)V

    goto :goto_2

    .line 784
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/view/CustomMediumTextView;->setText(Ljava/lang/CharSequence;)V

    .line 785
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/view/CustomMediumTextView;->setVisibility(I)V

    .line 787
    :goto_2
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 788
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    goto :goto_3

    .line 790
    :cond_3
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1, p3}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    :goto_3
    return-void
.end method

.method private setUnconnectedStateView()V
    .locals 7

    .line 721
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 722
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f050030

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getColor(I)I

    move-result v1

    .line 724
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f0f00dc

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v5, 0x7f0f0107

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 725
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 726
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    .line 729
    new-instance v5, Lcom/igrs/freelink/fragment/HomeFragment$11;

    invoke-direct {v5, p0}, Lcom/igrs/freelink/fragment/HomeFragment$11;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    .line 754
    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v2, 0x21

    .line 755
    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 756
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 757
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->getCarModel()Ljava/lang/String;

    move-result-object v1

    .line 759
    invoke-static {v1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object v1

    invoke-direct {p0, v1, v6}, Lcom/igrs/freelink/fragment/HomeFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;Z)I

    move-result v1

    .line 760
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v2, v2, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivState:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 762
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f0f00f5

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/igrs/freelink/view/CustomMediumTextView;->setText(Ljava/lang/CharSequence;)V

    .line 763
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvState:Lcom/igrs/freelink/view/CustomMediumTextView;

    invoke-virtual {v1, v6}, Lcom/igrs/freelink/view/CustomMediumTextView;->setVisibility(I)V

    .line 765
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 766
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->tvStateHint:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0, v6}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    return-void
.end method

.method private showApInfo()V
    .locals 3

    .line 410
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    if-nez v0, :cond_0

    .line 411
    new-instance v0, Lcom/igrs/dialog/AlertDialog;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/igrs/dialog/AlertDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    const/4 v1, 0x0

    .line 412
    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AlertDialog;->setCancelable(Z)V

    .line 413
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    const v1, 0x7f0f0105

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AlertDialog;->setTitle(Ljava/lang/String;)V

    .line 414
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->apDialog:Lcom/igrs/dialog/AlertDialog;

    const v1, 0x7f0f00fd

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/igrs/freelink/fragment/HomeFragment$2;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$2;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {v0, v1, v2}, Lcom/igrs/dialog/AlertDialog;->set1ConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private showCarModel(Lcom/igrs/freelink/carenum/CarModel;Z)I
    .locals 1

    .line 843
    sget-object v0, Lcom/igrs/freelink/fragment/HomeFragment$14;->$SwitchMap$com$igrs$freelink$carenum$CarModel:[I

    invoke-virtual {p1}, Lcom/igrs/freelink/carenum/CarModel;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const p1, 0x7f0700b7

    return p1

    :cond_0
    if-eqz p2, :cond_1

    const p1, 0x7f0700ba

    goto :goto_0

    :cond_1
    const p1, 0x7f0700bb

    :goto_0
    return p1

    :cond_2
    if-eqz p2, :cond_3

    const p1, 0x7f0700e5

    goto :goto_1

    :cond_3
    const p1, 0x7f0700eb

    :goto_1
    return p1
.end method

.method private showHIDFail(Ljava/lang/String;Z)V
    .locals 2

    .line 323
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    if-eqz v0, :cond_0

    .line 324
    invoke-virtual {v0}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    .line 326
    :cond_0
    new-instance v0, Lcom/igrs/dialog/AlertDialog;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/igrs/dialog/AlertDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    const/4 v1, 0x0

    .line 327
    invoke-virtual {v0, v1}, Lcom/igrs/dialog/AlertDialog;->setCancelable(Z)V

    .line 328
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    invoke-virtual {v0, p1}, Lcom/igrs/dialog/AlertDialog;->setTitle(Ljava/lang/String;)V

    .line 330
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->alertDialog:Lcom/igrs/dialog/AlertDialog;

    const v0, 0x7f0f00fd

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/fragment/HomeFragment$1;

    invoke-direct {v1, p0, p2}, Lcom/igrs/freelink/fragment/HomeFragment$1;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;Z)V

    invoke-virtual {p1, v0, v1}, Lcom/igrs/dialog/AlertDialog;->set1ConfirmButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showLoading(Z)V
    .locals 1

    if-eqz p1, :cond_1

    .line 447
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz p1, :cond_0

    return-void

    .line 451
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->deviceBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 452
    new-instance p1, Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/igrs/dialog/LoadingDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    const v0, 0x7f0f00eb

    .line 453
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    .line 454
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    new-instance v0, Lcom/igrs/freelink/fragment/HomeFragment$4;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/fragment/HomeFragment$4;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/LoadingDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/igrs/dialog/LoadingDialog;

    .line 460
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {p1}, Lcom/igrs/dialog/LoadingDialog;->show()Lcom/igrs/dialog/LoadingDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 462
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 465
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 466
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 467
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz p1, :cond_2

    .line 469
    :try_start_1
    invoke-virtual {p1}, Lcom/igrs/dialog/LoadingDialog;->dismiss()V

    .line 470
    iput-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public checkState()Z
    .locals 10

    # hmod: сбросить устаревшую «машина подключена по Bluetooth», если звук уже отключён
    invoke-static {}, Lcom/igrs/fix/A2dpCheck;->validate()V

    .line 483
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    const-string v1, "checkState()"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 484
    iput-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->isCheckStateShow:Z

    .line 485
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    const v2, 0x7f0f001f

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_e

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 528
    :cond_0
    invoke-direct {p0, v4}, Lcom/igrs/freelink/fragment/HomeFragment;->checkPrm(Z)Z

    move-result v1

    const v5, 0x7f0700be

    if-nez v1, :cond_1

    .line 531
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    const v7, 0x7f0f0045

    invoke-virtual {v6, v7}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v5, v6, v3}, Lcom/igrs/freelink/fragment/HomeFragment;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 532
    iget-object v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v3, v3, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v2, v2, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v2, v4}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 534
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v2, v2, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v3, Lcom/igrs/freelink/fragment/HomeFragment$6;

    invoke-direct {v3, p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment$6;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;Z)V

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v0

    .line 566
    :cond_1
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mLocationManager:Landroid/location/LocationManager;

    if-eqz v1, :cond_2

    const-string v6, "gps"

    invoke-virtual {v1, v6}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 568
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v6, 0x7f0f0046

    invoke-virtual {v1, v6}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v5, v1, v3}, Lcom/igrs/freelink/fragment/HomeFragment;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 569
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 570
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v4}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 571
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v2, Lcom/igrs/freelink/fragment/HomeFragment$7;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$7;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v0

    .line 582
    :cond_2
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v5, "wifi"

    invoke-virtual {v1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 583
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3

    .line 584
    iget-object v5, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v5, v5, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v5, v4}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 585
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v5, 0x7f0f0130

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0700ec

    invoke-direct {p0, v5, v4, v3}, Lcom/igrs/freelink/fragment/HomeFragment;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 586
    iget-object v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v3, v3, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 587
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v2, v2, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v3, Lcom/igrs/freelink/fragment/HomeFragment$8;

    invoke-direct {v3, p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment$8;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;Landroid/net/wifi/WifiManager;)V

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v0

    .line 601
    :cond_3
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, " StateView btnState-> a2dpDevices:"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v5

    iget-object v5, v5, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    const-string v2, " isScreenRecord:"

    const-string v5, " Current_device:"

    const-string v6, "StateView btnState-> RuntimeInfo.ser_p2p_mac:"

    const/4 v7, 0x4

    if-eqz v1, :cond_d

    .line 603
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v8

    iget-object v8, v8, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v8}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/igrs/freelink/entity/Device;

    .line 604
    iget-object v8, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v6

    invoke-virtual {v6}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v5

    iget-object v5, v5, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_4

    .line 606
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v7}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 607
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->setUnconnectedStateView()V

    return v0

    :cond_4
    const-string v2, "00:00:00:00:00:00"

    .line 610
    iget-object v5, v1, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "02:00:00:00:00:00"

    iget-object v5, v1, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_2

    .line 615
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v8, v1, Lcom/igrs/freelink/entity/Device;->updateTime:J

    sub-long/2addr v5, v8

    const-wide/16 v8, 0x3a98

    cmp-long v2, v5, v8

    if-lez v2, :cond_9

    .line 616
    sget-boolean v2, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    if-eqz v2, :cond_6

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 617
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/igrs/freelink/entity/Device;->updateTime:J

    return v0

    .line 620
    :cond_6
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u626b\u63cf\u8bbe\u5907\u8d85\u65f6\u4e86"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_7

    .line 622
    invoke-virtual {v0}, Lcom/igrs/dialog/LoadingDialog;->dismiss()V

    .line 624
    :cond_7
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 625
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 626
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object v0

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v5, 0x7f0f00df

    invoke-virtual {v2, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xbb8

    invoke-virtual {v0, v1, v2, v5}, Lcom/igrs/freelink/util/IgrsToast;->showToast_error(Landroid/app/Application;Ljava/lang/String;I)V

    .line 627
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 629
    :cond_8
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0, v7}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 630
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->setUnconnectedStateView()V

    goto/16 :goto_3

    .line 632
    :cond_9
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v4}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 634
    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    if-eqz v1, :cond_a

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    if-eqz v1, :cond_a

    goto :goto_0

    :cond_a
    move v0, v4

    .line 637
    :goto_0
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/util/ConfigUtil;->getCarModel()Ljava/lang/String;

    move-result-object v1

    .line 639
    invoke-static {v1}, Lcom/igrs/freelink/carenum/CarModel;->matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->showCarModel(Lcom/igrs/freelink/carenum/CarModel;Z)I

    move-result v1

    .line 640
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f0f00f3

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v3

    iget-object v3, v3, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/igrs/freelink/fragment/HomeFragment;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 641
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v2, 0x7f0f00db

    goto :goto_1

    :cond_b
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v2, 0x7f0f0038

    :goto_1
    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 611
    :cond_c
    :goto_2
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v7}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 612
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->setUnconnectedStateView()V

    return v0

    .line 644
    :cond_d
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/igrs/util/RuntimeInfo;->ser_p2p_mac:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0, v7}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 647
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->setUnconnectedStateView()V

    .line 649
    :goto_3
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v1, Lcom/igrs/freelink/fragment/HomeFragment$9;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/fragment/HomeFragment$9;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v4

    .line 487
    :cond_e
    :goto_4
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v5, 0x7f0f0027

    invoke-virtual {v1, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v6, 0x7f0700e3

    invoke-direct {p0, v6, v1, v3}, Lcom/igrs/freelink/fragment/HomeFragment;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 488
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object v1

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    .line 489
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v4}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 491
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object v1, v1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v2, Lcom/igrs/freelink/fragment/HomeFragment$5;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$5;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v0
.end method

.method synthetic lambda$onViewCreated$0$com-igrs-freelink-fragment-HomeFragment(Landroid/view/View;)V
    .locals 1

    .line 192
    new-instance p1, Lcom/igrs/dialog/HelpDialog;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/igrs/dialog/HelpDialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/igrs/dialog/HelpDialog;->show()V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$com-igrs-freelink-fragment-HomeFragment(Landroid/view/View;)V
    .locals 2

    .line 198
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/SettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$com-igrs-freelink-fragment-HomeFragment(Landroid/view/View;)V
    .locals 2

    .line 201
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/DevicesListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 819
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 820
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onActivityResult requestCode="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized onApEventBus(Lcom/igrs/event/ApEvent;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "->onP2pEventBus->TYPE_P2P_FAIL p2pRetryCount:"

    monitor-enter p0

    .line 259
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 260
    iget v1, p1, Lcom/igrs/event/ApEvent;->code:I

    const/16 v2, 0x2763

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    .line 261
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 263
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 264
    iget p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    const/4 v2, 0x1

    if-ge p1, v2, :cond_0

    add-int/2addr p1, v2

    .line 265
    iput p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    .line 266
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    goto :goto_0

    .line 272
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 274
    :cond_1
    iget p1, p1, Lcom/igrs/event/ApEvent;->code:I

    const/16 v0, 0x2761

    if-ne p1, v0, :cond_2

    .line 275
    iput v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onConnectStateEventBus(Lcom/igrs/freelink/event/ConnectStateEvent;)V
    .locals 11
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "dif \u6295\u5c4f cmd->dif:"

    const-string v1, "->onConnectStateEventBus->TYPE_CONNECTED  from:"

    const-string v2, "->onConnectStateEventBus->TYPE_DISCONNECTED  from:"

    const-string v3, "dif p2p \u8fde\u63a5->dif:"

    const-string v4, "ConnectStateEvent ="

    monitor-enter p0

    .line 346
    :try_start_0
    iget-object v5, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/igrs/freelink/event/ConnectStateEvent;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    iget v4, p1, Lcom/igrs/freelink/event/ConnectStateEvent;->code:I

    const-wide/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x0

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_1

    .line 392
    :pswitch_0
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/igrs/freelink/event/ConnectStateEvent;->from:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    invoke-direct {p0, v8}, Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V

    .line 394
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 395
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 380
    :pswitch_1
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    .line 381
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/igrs/freelink/event/ConnectStateEvent;->from:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v9, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    sub-long/2addr v3, v9

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    invoke-direct {p0, v8}, Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V

    .line 384
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 385
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 371
    :pswitch_2
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v9, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    sub-long/2addr v2, v9

    div-long/2addr v2, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    .line 373
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 374
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 375
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_0

    const v1, 0x7f0f00ec

    .line 376
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    .line 377
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, v8, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_1

    .line 389
    :pswitch_3
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    goto/16 :goto_1

    :pswitch_4
    const/4 v0, 0x1

    .line 349
    iput-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->isConnecting:Z

    .line 350
    iput v8, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    .line 351
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v1, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 352
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v1, v7}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    .line 354
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-nez v1, :cond_1

    .line 355
    invoke-direct {p0, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V

    .line 357
    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_4

    .line 358
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    const v1, 0x7f0f00eb

    if-eqz v0, :cond_3

    .line 359
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 360
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    goto :goto_0

    .line 362
    :cond_2
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    goto :goto_0

    .line 365
    :cond_3
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {p0, v1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    .line 368
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, v8, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1

    .line 398
    :pswitch_5
    invoke-direct {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->showApInfo()V

    .line 404
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b0044

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 174
    invoke-static {p1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    .line 175
    invoke-virtual {p1}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 873
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 874
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 875
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 876
    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 878
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mGpsMonitor:Landroid/database/ContentObserver;

    if-eqz v0, :cond_1

    .line 879
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mGpsMonitor:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 880
    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mGpsMonitor:Landroid/database/ContentObserver;

    .line 882
    :cond_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 883
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 884
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    if-eqz v0, :cond_2

    .line 885
    invoke-virtual {v0}, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->unbind()V

    .line 886
    iput-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    :cond_2
    return-void
.end method

.method public declared-synchronized onP2pEventBus(Lcom/igrs/event/P2pEvent;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "->onP2pEventBus->TYPE_P2P_FAIL p2pRetryCount:"

    monitor-enter p0

    .line 236
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 237
    iget v1, p1, Lcom/igrs/event/P2pEvent;->code:I

    const/16 v2, 0x2763

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    .line 238
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 240
    iget p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 241
    iput p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    .line 242
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 244
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->connect()V

    goto :goto_0

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x3a98

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 251
    :cond_1
    iget p1, p1, Lcom/igrs/event/P2pEvent;->code:I

    const/16 v0, 0x2761

    if-ne p1, v0, :cond_2

    .line 252
    iput v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->p2pRetryCount:I

    .line 253
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onPause()V
    .locals 1

    .line 857
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const-string v0, "HomeFragment onPause"

    .line 858
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    .line 797
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 v0, 0x0

    .line 798
    aget v1, p3, v0

    if-nez v1, :cond_0

    .line 800
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "gps"

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 804
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRequestPermissionsResult  ->requestCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget p2, p3, v0

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :catch_0
    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 4

    .line 700
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 701
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResume isShowHelp="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lcom/igrs/util/Common;->isShowHelp:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/service/BaseService;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/util/Common;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 703
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/igrs/freelink/service/BaseService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 705
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/igrs/freelink/service/DiscoverService;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/util/Common;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 706
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 714
    :cond_1
    iget-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->isCheckStateShow:Z

    if-nez v0, :cond_2

    .line 715
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 0

    .line 868
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method

.method public declared-synchronized onSystemEventBus(Lcom/igrs/freelink/event/SystemEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "HomeFragment SystemEvent code="

    monitor-enter p0

    .line 216
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 218
    iget p1, p1, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2715

    if-eq p1, v0, :cond_0

    const/16 v0, 0x271f

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2730

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2731

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 223
    invoke-direct {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V

    .line 224
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onTcpEventBus(Lcom/igrs/event/TcpEvent;)V
    .locals 10
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        sticky = true
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "dif all CONNECT->activeState:"

    const-string v1, "dif all CONNECT->dif:"

    const-string v2, "->onTcpEventBus->event code:"

    monitor-enter p0

    .line 281
    :try_start_0
    iget-object v3, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/igrs/event/TcpEvent;->code:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ",event.Cmd_0.activeState="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    const/4 v5, 0x1

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    iget-object v4, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget v4, v4, Lcom/igrs/event/Cmd_0;->activeState:I

    :goto_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/greenrobot/eventbus/EventBus;->removeStickyEvent(Ljava/lang/Object;)Z

    .line 283
    iget v2, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v3, 0x2760

    if-ne v2, v3, :cond_1

    .line 284
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz p1, :cond_a

    const v0, 0x7f0f0115

    .line 285
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    goto/16 :goto_2

    .line 286
    :cond_1
    iget v2, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v3, 0x2761

    const/4 v4, 0x0

    if-ne v2, v3, :cond_3

    .line 287
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 288
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/igrs/freelink/fragment/HomeFragment;->btTime:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iget-object v1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    if-eqz v1, :cond_a

    .line 290
    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget v0, v0, Lcom/igrs/event/Cmd_0;->activeState:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    iget-object v0, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    iget v0, v0, Lcom/igrs/event/Cmd_0;->activeState:I

    if-ne v0, v5, :cond_2

    .line 292
    iget-object p1, p1, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    invoke-static {p1}, Lcom/igrs/freelink/util/ToActivateUtils;->showActivateDialog(Lcom/igrs/event/Cmd_0;)V

    goto/16 :goto_2

    .line 294
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz p1, :cond_a

    const v0, 0x7f0f0129

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/LoadingDialog;->setTitle(I)Lcom/igrs/dialog/LoadingDialog;

    goto :goto_2

    .line 297
    :cond_3
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2766

    if-ne v0, v1, :cond_8

    .line 298
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->errorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 300
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/igrs/dialog/LoadingDialog;->dismiss()V

    .line 301
    :cond_4
    iget v0, p1, Lcom/igrs/event/TcpEvent;->state:I

    if-eq v0, v5, :cond_a

    .line 302
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    .line 304
    invoke-static {}, Lcom/igrs/freelink/util/Rom;->isOppo()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "OnePlus"

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 308
    :cond_5
    iget v0, p1, Lcom/igrs/event/TcpEvent;->state:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6

    const p1, 0x7f0f00fb

    .line 309
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 310
    invoke-direct {p0, p1, v2}, Lcom/igrs/freelink/fragment/HomeFragment;->showHIDFail(Ljava/lang/String;Z)V

    goto :goto_2

    .line 311
    :cond_6
    iget p1, p1, Lcom/igrs/event/TcpEvent;->state:I

    if-nez p1, :cond_a

    const p1, 0x7f0f00fc

    .line 312
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 313
    invoke-direct {p0, p1, v2}, Lcom/igrs/freelink/fragment/HomeFragment;->showHIDFail(Ljava/lang/String;Z)V

    goto :goto_2

    :cond_7
    :goto_1
    const p1, 0x7f0f00fa

    .line 305
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 306
    invoke-direct {p0, p1, v5}, Lcom/igrs/freelink/fragment/HomeFragment;->showHIDFail(Ljava/lang/String;Z)V

    goto :goto_2

    .line 317
    :cond_8
    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2762

    if-eq v0, v1, :cond_9

    iget v0, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v1, 0x2765

    if-eq v0, v1, :cond_9

    iget p1, p1, Lcom/igrs/event/TcpEvent;->code:I

    const/16 v0, 0x2767

    if-ne p1, v0, :cond_a

    .line 318
    :cond_9
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    :cond_a
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 180
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 181
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string p2, "android.location.PROVIDERS_CHANGED"

    .line 182
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 183
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 185
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "location_providers_allowed"

    invoke-static {p2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mGpsMonitor:Landroid/database/ContentObserver;

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 188
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "location"

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->mLocationManager:Landroid/location/LocationManager;

    .line 189
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivList:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 190
    invoke-virtual {p0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 191
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnConnectionHelp:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance p2, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnQuickSetting:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance p2, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment;->binding:Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->ivList:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance p2, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/fragment/HomeFragment$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/freelink/fragment/HomeFragment;)V

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method
