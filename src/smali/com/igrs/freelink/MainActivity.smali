.class public Lcom/igrs/freelink/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"


# instance fields
.field private binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

.field private brightnessDialog:Lcom/igrs/dialog/SetBrightnessDialog;

.field private helpDialog:Lcom/igrs/dialog/HelpDialog;

.field private listFragment:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private moonDialog:Lcom/igrs/dialog/SetMoonDialog;

.field private pwdDialog:Lcom/igrs/dialog/SetPwdDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeHome()V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeCar()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeSetting()V

    return-void
.end method

.method static synthetic access$300(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->startBaseService()V

    return-void
.end method

.method private changeCar()V
    .locals 3

    .line 258
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivHome:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 259
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivCar:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 260
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivSetting:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    return-void
.end method

.method private changeHome()V
    .locals 2

    .line 252
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivHome:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 253
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivCar:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 254
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivSetting:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    return-void
.end method

.method private changeSetting()V
    .locals 2

    .line 264
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivHome:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 265
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivCar:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 266
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivSetting:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    return-void
.end method

.method private onStorePermission()V
    .locals 2

    .line 217
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 218
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3eb

    .line 220
    invoke-virtual {p0, v0, v1}, Lcom/igrs/freelink/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method private startBaseService()V
    .locals 2

    const-string v0, "MainActivity->start BaseService"

    .line 229
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 230
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/service/BaseService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 231
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const/4 v0, 0x1

    .line 232
    sput-boolean v0, Lcom/igrs/util/Common;->isShowHelp:Z

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 271
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 272
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v1, "android.intent.category.HOME"

    .line 273
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 274
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onCarClick(Landroid/view/View;)V
    .locals 1

    .line 242
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeCar()V

    .line 243
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 48
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    .line 50
    invoke-virtual {p0}, Lcom/igrs/freelink/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/MainActivity$1;-><init>(Lcom/igrs/freelink/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const p1, 0x7f0b0020

    .line 65
    invoke-static {p0, p1}, Landroidx/databinding/DataBindingUtil;->setContentView(Landroid/app/Activity;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iput-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    .line 66
    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {p1}, Landroidx/appcompat/widget/LinearLayoutCompat;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    .line 67
    invoke-static {p0}, Lcom/igrs/util/Common;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->bottomMargin:I

    .line 68
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object v0, v0, Lcom/igrs/freelink/databinding/ActivityMainBinding;->layoutBottom:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/LinearLayoutCompat;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    .line 70
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->ivHome:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setActivated(Z)V

    .line 71
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    const-string v0, "home"

    invoke-static {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/HomeFragment;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    const-string v0, "car"

    invoke-static {v0}, Lcom/igrs/freelink/fragment/CarFragment;->newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/CarFragment;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    const-string v0, "setting"

    invoke-static {v0}, Lcom/igrs/freelink/fragment/SettingFragment;->newInstance(Ljava/lang/String;)Lcom/igrs/freelink/fragment/SettingFragment;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    new-instance v0, Lcom/igrs/freelink/adapter/FragmentPageAdapter;

    iget-object v1, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/igrs/freelink/adapter/FragmentPageAdapter;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/ArrayList;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 75
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    iget-object v0, p0, Lcom/igrs/freelink/MainActivity;->listFragment:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setOffscreenPageLimit(I)V

    .line 76
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    new-instance v0, Lcom/igrs/freelink/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/MainActivity$2;-><init>(Lcom/igrs/freelink/MainActivity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->registerOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 106
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/util/ConfigUtil;->getIsHelpShow()Z

    move-result p1

    if-nez p1, :cond_0

    .line 107
    new-instance p1, Lcom/igrs/dialog/HelpDialog;

    invoke-direct {p1, p0}, Lcom/igrs/dialog/HelpDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/freelink/MainActivity;->helpDialog:Lcom/igrs/dialog/HelpDialog;

    .line 108
    invoke-virtual {p1}, Lcom/igrs/dialog/HelpDialog;->show()V

    .line 109
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->helpDialog:Lcom/igrs/dialog/HelpDialog;

    new-instance v0, Lcom/igrs/freelink/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/MainActivity$3;-><init>(Lcom/igrs/freelink/MainActivity;)V

    invoke-virtual {p1, v0}, Lcom/igrs/dialog/HelpDialog;->setOnISeeClickListener(Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;)V

    goto :goto_0

    .line 117
    :cond_0
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->startBaseService()V

    :goto_0
    # hmod: тихая проверка обновлений, не чаще раза в сутки
    invoke-static {p0}, Lcom/igrs/fix/Updater;->autoCheck(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "MainActivity ------------onDestroy-----------"

    .line 288
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 289
    sput-boolean v0, Lcom/igrs/util/Common;->isShowHelp:Z

    # hmod: машина подключена — окно закрылось, а сессия и службы остаются
    invoke-static {}, Lcom/igrs/fix/SessionQuiet;->keepOnMainDestroy()Z

    move-result v0

    if-nez v0, :hmod_keep_session

    .line 290
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    .line 291
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/service/BaseService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 292
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/freelink/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 293
    :hmod_keep_session
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onHomeClick(Landroid/view/View;)V
    .locals 1

    .line 237
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeHome()V

    .line 238
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(I)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 212
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    # hmod: пересоздать после смены темы, если машина не подключена
    invoke-static {p0}, Lcom/igrs/fix/Ui;->onMainResume(Landroid/app/Activity;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    # hmod: система сменила тему при открытом главном экране
    invoke-static {p0}, Lcom/igrs/fix/Ui;->onMainResume(Landroid/app/Activity;)V

    return-void
.end method

.method public onSettingClick(Landroid/view/View;)V
    .locals 1

    .line 247
    invoke-direct {p0}, Lcom/igrs/freelink/MainActivity;->changeSetting()V

    .line 248
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity;->binding:Lcom/igrs/freelink/databinding/ActivityMainBinding;

    iget-object p1, p1, Lcom/igrs/freelink/databinding/ActivityMainBinding;->viewPage:Landroidx/viewpager2/widget/ViewPager2;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(I)V

    return-void
.end method
