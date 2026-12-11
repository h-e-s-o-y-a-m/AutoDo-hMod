.class public Lcom/igrs/freelink/AboutActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AboutActivity.java"


# instance fields
.field private count:I

.field private layout_title:Landroid/widget/RelativeLayout;

.field private layout_version:Landroid/widget/TextView;

.field private loadingDialog:Lcom/igrs/dialog/LoadingDialog;

.field private rl_open_icp:Landroid/widget/RelativeLayout;

.field private rootAbout:Landroidx/appcompat/widget/LinearLayoutCompat;

.field private time:J

.field private txt_open_source_license:Landroid/widget/TextView;

.field private txt_soft_agreement:Landroid/widget/TextView;

.field private txt_soft_privacy_policy:Landroid/widget/TextView;

.field private txt_version:Landroid/widget/TextView;

.field versionHelper:Lcom/igrs/igrsota/VersionHelper;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-wide/16 v0, 0x0

    .line 104
    iput-wide v0, p0, Lcom/igrs/freelink/AboutActivity;->time:J

    const/4 v0, 0x1

    .line 105
    iput v0, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/AboutActivity;)Lcom/igrs/dialog/LoadingDialog;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/igrs/freelink/AboutActivity;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/freelink/AboutActivity;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/igrs/freelink/AboutActivity;->layout_version:Landroid/widget/TextView;

    return-object p0
.end method

.method private testDemo()Z
    .locals 6

    .line 108
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 109
    iget-wide v2, p0, Lcom/igrs/freelink/AboutActivity;->time:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-gez v2, :cond_0

    .line 110
    iget v2, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    goto :goto_0

    .line 112
    :cond_0
    iput v3, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    .line 114
    :goto_0
    iput-wide v0, p0, Lcom/igrs/freelink/AboutActivity;->time:J

    .line 115
    iget v0, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_1

    .line 116
    iput v3, p0, Lcom/igrs/freelink/AboutActivity;->count:I

    :cond_1
    return v3
.end method

.method private update()V
    .locals 7

    const-string v0, " code= "

    .line 162
    iget-object v1, p0, Lcom/igrs/freelink/AboutActivity;->layout_version:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 163
    new-instance v1, Lcom/igrs/dialog/LoadingDialog;

    invoke-direct {v1, p0}, Lcom/igrs/dialog/LoadingDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/igrs/freelink/AboutActivity;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    const v2, 0x7f0f0103

    .line 164
    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/igrs/dialog/LoadingDialog;->setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;

    .line 165
    iget-object v1, p0, Lcom/igrs/freelink/AboutActivity;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    new-instance v2, Lcom/igrs/freelink/AboutActivity$3;

    invoke-direct {v2, p0}, Lcom/igrs/freelink/AboutActivity$3;-><init>(Lcom/igrs/freelink/AboutActivity;)V

    invoke-virtual {v1, v2}, Lcom/igrs/dialog/LoadingDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/igrs/dialog/LoadingDialog;

    .line 171
    iget-object v1, p0, Lcom/igrs/freelink/AboutActivity;->loadingDialog:Lcom/igrs/dialog/LoadingDialog;

    invoke-virtual {v1}, Lcom/igrs/dialog/LoadingDialog;->show()Lcom/igrs/dialog/LoadingDialog;

    .line 173
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/freelink/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.igrs.auto"

    const/4 v3, 0x1

    .line 174
    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 176
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 177
    iget v4, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    const-string v5, "versionCallback"

    .line 178
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " name= "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    new-instance v0, Lcom/igrs/igrsota/VersionHelper;

    new-instance v5, Lcom/igrs/igrsota/entity/CheckParams;

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {v5, v4, v2, v1, v3}, Lcom/igrs/igrsota/entity/CheckParams;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v1, Lcom/igrs/freelink/AboutActivity$4;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/AboutActivity$4;-><init>(Lcom/igrs/freelink/AboutActivity;)V

    invoke-direct {v0, p0, v5, v1}, Lcom/igrs/igrsota/VersionHelper;-><init>(Landroid/app/Activity;Lcom/igrs/igrsota/entity/CheckParams;Lcom/igrs/igrsota/VersionHelper$VersionBack;)V

    iput-object v0, p0, Lcom/igrs/freelink/AboutActivity;->versionHelper:Lcom/igrs/igrsota/VersionHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, "url"

    const-string v1, "title"

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 132
    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    const-class v2, Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x7f0f00c3

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "file:///android_asset/privacy_policy_20230517.html"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 129
    :sswitch_1
    new-instance p1, Landroid/content/Intent;

    const-class v2, Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x7f0f00c2

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "file:///android_asset/service_agreement_20230517.html"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 135
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v2, Lcom/igrs/freelink/WebViewFullActivity;

    invoke-direct {p1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "size"

    const/4 v3, 0x1

    .line 136
    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const v2, 0x7f0f00b4

    .line 137
    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "file:///android_asset/other_open_source_infos.html"

    .line 138
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 139
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 146
    :sswitch_3
    new-instance p1, Landroid/content/Intent;

    const-string v0, "https://beian.miit.gov.cn/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 147
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 142
    :sswitch_4
    invoke-direct {p0}, Lcom/igrs/freelink/AboutActivity;->update()V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f080108 -> :sswitch_4
        0x7f080198 -> :sswitch_3
        0x7f080241 -> :sswitch_2
        0x7f080244 -> :sswitch_1
        0x7f080245 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    .line 49
    invoke-virtual {p0}, Lcom/igrs/freelink/AboutActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/AboutActivity$1;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/AboutActivity$1;-><init>(Lcom/igrs/freelink/AboutActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const p1, 0x7f0b001c

    .line 62
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->setContentView(I)V

    const p1, 0x7f080106

    .line 63
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->layout_title:Landroid/widget/RelativeLayout;

    const p1, 0x7f080198

    .line 64
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->rl_open_icp:Landroid/widget/RelativeLayout;

    const p1, 0x7f080108

    .line 65
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->layout_version:Landroid/widget/TextView;

    const p1, 0x7f080244

    .line 66
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_soft_agreement:Landroid/widget/TextView;

    const p1, 0x7f080245

    .line 67
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_soft_privacy_policy:Landroid/widget/TextView;

    const p1, 0x7f080241

    .line 68
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_open_source_license:Landroid/widget/TextView;

    .line 69
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity;->layout_title:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    .line 70
    invoke-static {p0}, Lcom/igrs/util/Common;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->topMargin:I

    .line 71
    iget-object v0, p0, Lcom/igrs/freelink/AboutActivity;->layout_title:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const p1, 0x7f0800dc

    .line 72
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/AboutActivity$2;

    invoke-direct {v0, p0}, Lcom/igrs/freelink/AboutActivity$2;-><init>(Lcom/igrs/freelink/AboutActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    invoke-virtual {p0}, Lcom/igrs/freelink/AboutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "changeLanguage="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "onConfigurationChanged"

    invoke-static {v1, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity;->rl_open_icp:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    .line 82
    invoke-static {p0}, Lcom/igrs/util/Common;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Lcom/igrs/freelink/AboutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f06010d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->bottomMargin:I

    .line 83
    iget-object v1, p0, Lcom/igrs/freelink/AboutActivity;->rl_open_icp:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const p1, 0x7f080249

    .line 95
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/AboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_version:Landroid/widget/TextView;

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f012d

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " V1.3.51.215"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_soft_agreement:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u300a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v3, 0x7f0f00c2

    invoke-virtual {p0, v3}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300b"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_soft_privacy_policy:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v4, 0x7f0f00c3

    invoke-virtual {p0, v4}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity;->txt_open_source_license:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v2, 0x7f0f00b4

    invoke-virtual {p0, v2}, Lcom/igrs/freelink/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    sput-boolean v0, Lcom/igrs/igrsota/VersionHelper;->isTest:Z

    return-void
.end method
