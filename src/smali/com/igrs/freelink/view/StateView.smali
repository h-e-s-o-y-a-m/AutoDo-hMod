.class public Lcom/igrs/freelink/view/StateView;
.super Landroid/widget/LinearLayout;
.source "StateView.java"


# instance fields
.field private final ACCESS_FINE_LOCATION:I

.field private context:Landroid/content/Context;

.field private img_state:Landroid/widget/ImageView;

.field private layout_state:Landroid/widget/LinearLayout;

.field private final mGpsMonitor:Landroid/database/ContentObserver;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private txt_btn_state:Landroid/widget/TextView;

.field private txt_residue_count:Landroid/widget/TextView;

.field private txt_state:Landroid/widget/TextView;

.field private txt_sub_state:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 65
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x3e9

    .line 51
    iput v0, p0, Lcom/igrs/freelink/view/StateView;->ACCESS_FINE_LOCATION:I

    .line 324
    new-instance v0, Lcom/igrs/freelink/view/StateView$8;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/view/StateView$8;-><init>(Lcom/igrs/freelink/view/StateView;)V

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 333
    new-instance v0, Lcom/igrs/freelink/view/StateView$9;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/igrs/freelink/view/StateView$9;-><init>(Lcom/igrs/freelink/view/StateView;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->mGpsMonitor:Landroid/database/ContentObserver;

    .line 66
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    .line 67
    invoke-direct {p0}, Lcom/igrs/freelink/view/StateView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 71
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x3e9

    .line 51
    iput p2, p0, Lcom/igrs/freelink/view/StateView;->ACCESS_FINE_LOCATION:I

    .line 324
    new-instance p2, Lcom/igrs/freelink/view/StateView$8;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/view/StateView$8;-><init>(Lcom/igrs/freelink/view/StateView;)V

    iput-object p2, p0, Lcom/igrs/freelink/view/StateView;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 333
    new-instance p2, Lcom/igrs/freelink/view/StateView$9;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/igrs/freelink/view/StateView$9;-><init>(Lcom/igrs/freelink/view/StateView;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/igrs/freelink/view/StateView;->mGpsMonitor:Landroid/database/ContentObserver;

    .line 72
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    .line 73
    invoke-direct {p0}, Lcom/igrs/freelink/view/StateView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x3e9

    .line 51
    iput p2, p0, Lcom/igrs/freelink/view/StateView;->ACCESS_FINE_LOCATION:I

    .line 324
    new-instance p2, Lcom/igrs/freelink/view/StateView$8;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/view/StateView$8;-><init>(Lcom/igrs/freelink/view/StateView;)V

    iput-object p2, p0, Lcom/igrs/freelink/view/StateView;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 333
    new-instance p2, Lcom/igrs/freelink/view/StateView$9;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/igrs/freelink/view/StateView$9;-><init>(Lcom/igrs/freelink/view/StateView;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/igrs/freelink/view/StateView;->mGpsMonitor:Landroid/database/ContentObserver;

    .line 78
    invoke-direct {p0}, Lcom/igrs/freelink/view/StateView;->init()V

    .line 79
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    .line 80
    invoke-direct {p0}, Lcom/igrs/freelink/view/StateView;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/view/StateView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/igrs/freelink/view/StateView;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/freelink/view/StateView;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/freelink/view/StateView;)Landroid/location/LocationManager;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/igrs/freelink/view/StateView;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/freelink/view/StateView;)Landroid/widget/LinearLayout;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/igrs/freelink/view/StateView;->layout_state:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private init()V
    .locals 4

    .line 84
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b0095

    const/4 v2, 0x1

    .line 85
    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 86
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->mLocationManager:Landroid/location/LocationManager;

    const v0, 0x7f080105

    .line 87
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->layout_state:Landroid/widget/LinearLayout;

    const v0, 0x7f0800dd

    .line 88
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->img_state:Landroid/widget/ImageView;

    const v0, 0x7f080246

    .line 89
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_state:Landroid/widget/TextView;

    const v0, 0x7f080247

    .line 90
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_sub_state:Landroid/widget/TextView;

    const v0, 0x7f08023b

    .line 91
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    const v0, 0x7f080242

    .line 92
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/view/StateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    .line 94
    invoke-virtual {p0}, Lcom/igrs/freelink/view/StateView;->checkState()Z

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setStateView->isEnabled:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 97
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 98
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.location.PROVIDERS_CHANGED"

    .line 99
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/igrs/freelink/view/StateView;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 102
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_providers_allowed"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/igrs/freelink/view/StateView;->mGpsMonitor:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 106
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->img_state:Landroid/widget/ImageView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$1;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setStateView(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->layout_state:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 122
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->img_state:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 124
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    .line 125
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_state:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_state:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_state:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 130
    :goto_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 131
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_sub_state:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 133
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_sub_state:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->txt_sub_state:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public checkState()Z
    .locals 9

    .line 173
    invoke-virtual {p0}, Lcom/igrs/freelink/view/StateView;->setNoActivated()V

    .line 174
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 175
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-eqz v0, :cond_4

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const-string v6, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v6}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const v6, 0x7f0700be

    const v7, 0x7f0f00b3

    if-eqz v0, :cond_1

    .line 197
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 198
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v1, 0x7f0f0045

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0, v2}, Lcom/igrs/freelink/view/StateView;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 201
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$3;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$3;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v3

    .line 221
    :cond_1
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->mLocationManager:Landroid/location/LocationManager;

    if-eqz v0, :cond_2

    const-string v8, "gps"

    invoke-virtual {v0, v8}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 222
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 223
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v1, 0x7f0f0046

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0, v2}, Lcom/igrs/freelink/view/StateView;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 226
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$4;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$4;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v3

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 238
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v2

    const/4 v6, 0x3

    if-eq v2, v6, :cond_3

    .line 239
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 240
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v2, 0x7f0f0130

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v4, 0x7f0f0131

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v4, 0x7f0700e7

    invoke-direct {p0, v4, v1, v2}, Lcom/igrs/freelink/view/StateView;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 243
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v2, Lcom/igrs/freelink/view/StateView$5;

    invoke-direct {v2, p0, v0}, Lcom/igrs/freelink/view/StateView$5;-><init>(Lcom/igrs/freelink/view/StateView;Landroid/net/wifi/WifiManager;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v3

    .line 262
    :cond_3
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 263
    monitor-enter p0

    .line 264
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    new-instance v2, Lcom/igrs/freelink/view/StateView$6;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/view/StateView$6;-><init>(Lcom/igrs/freelink/view/StateView;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 295
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$7;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$7;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v5

    :catchall_0
    move-exception v0

    .line 295
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 176
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 177
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v1, 0x7f0f0027

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v4, 0x7f0700e3

    invoke-direct {p0, v4, v0, v2}, Lcom/igrs/freelink/view/StateView;->setStateView(ILjava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object v0

    iget-object v2, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    .line 179
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v2, 0x7f0f001f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 181
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$2;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$2;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v3
.end method

.method synthetic lambda$setNoActivated$0$com-igrs-freelink-view-StateView(Landroid/view/View;)V
    .locals 0

    .line 162
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 148
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->mGpsMonitor:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    :catch_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public setNoActivated()V
    .locals 4

    .line 155
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 156
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object v0

    iget v0, v0, Lcom/igrs/event/Cmd_0;->activeState:I

    const/4 v1, 0x1

    const v2, 0x7f0f00db

    if-ne v0, v1, :cond_0

    .line 157
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 158
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v3, 0x7f0f010e

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    new-instance v1, Lcom/igrs/freelink/view/StateView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/view/StateView$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/freelink/view/StateView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_residue_count:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 166
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView;->txt_btn_state:Landroid/widget/TextView;

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/freelink/MyApplication;->isScreenRecord:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/igrs/freelink/view/StateView;->context:Landroid/content/Context;

    const v2, 0x7f0f0113

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method
