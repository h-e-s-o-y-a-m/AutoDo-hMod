.class public Lcom/igrs/medialib/ScreenCaptureActivity;
.super Landroid/app/Activity;
.source "ScreenCaptureActivity.java"


# static fields
.field private static TAG:Ljava/lang/String; = "ScreenCaptureActivity"


# instance fields
.field private final PERMISSIONS_RESULT_CODE:I

.field REQUEST_MEDIA_PROJECTION:I

.field cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private encoderType:I

.field private exitHandler:Landroid/os/Handler;

.field private filePath:Ljava/lang/String;

.field private isChanged:Z

.field private isExit:Z

.field private permissions:[Ljava/lang/String;

.field private snackbar:Lcom/google/android/material/snackbar/Snackbar;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    const-class v0, Lcom/igrs/medialib/ScreenRecordService;

    iput-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->cls:Ljava/lang/Class;

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->isExit:Z

    .line 41
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->isChanged:Z

    const-string v1, "android.permission.RECORD_AUDIO"

    const-string v2, "android.permission.MODIFY_AUDIO_SETTINGS"

    .line 42
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->permissions:[Ljava/lang/String;

    const/16 v1, 0x457

    .line 43
    iput v1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->PERMISSIONS_RESULT_CODE:I

    .line 45
    iput v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    const-string v0, ""

    .line 46
    iput-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->filePath:Ljava/lang/String;

    const/16 v0, 0x3ea

    .line 199
    iput v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->REQUEST_MEDIA_PROJECTION:I

    .line 258
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/medialib/ScreenCaptureActivity$1;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/ScreenCaptureActivity$1;-><init>(Lcom/igrs/medialib/ScreenCaptureActivity;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->exitHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/ScreenCaptureActivity;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->isExit:Z

    return p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/ScreenCaptureActivity;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    return p0
.end method

.method private onPermissions()V
    .locals 9

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    iget-object v1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->permissions:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 78
    invoke-static {p0, v5}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_0

    .line 79
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    sget-object v6, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u6ca1\u5f97Permissions-:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 83
    :cond_0
    sget-object v6, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u6709\u7684Permissions-:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 86
    :cond_1
    sget-object v1, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "PackageName:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_3

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 88
    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 89
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 90
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    sget v2, Lcom/igrs/common/R$string;->txt_audio_title:I

    .line 92
    invoke-virtual {p0, v2}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v3

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/igrs/common/R$string;->txt_audio_hint:I

    .line 93
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/igrs/common/R$string;->txt_to_set:I

    new-instance v2, Lcom/igrs/medialib/ScreenCaptureActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenCaptureActivity$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/medialib/ScreenCaptureActivity;)V

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/igrs/common/R$string;->txt_cancel:I

    new-instance v2, Lcom/igrs/medialib/ScreenCaptureActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenCaptureActivity$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/medialib/ScreenCaptureActivity;)V

    .line 102
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    goto :goto_2

    .line 109
    :cond_2
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->showSnackBar()V

    .line 110
    iget-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->permissions:[Ljava/lang/String;

    const/16 v1, 0x457

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_2

    .line 113
    :cond_3
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->toStartRecorde()V

    :goto_2
    return-void
.end method

.method private showSnackBar()V
    .locals 6

    .line 119
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 120
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 121
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 122
    sget v3, Lcom/igrs/common/R$layout;->layout_snack_bar:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 123
    sget v3, Lcom/igrs/common/R$id;->ivAppIcon:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/AppCompatImageView;

    .line 124
    invoke-virtual {v3, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 125
    sget v1, Lcom/igrs/common/R$id;->title:I

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/AppCompatTextView;

    .line 126
    sget v3, Lcom/igrs/common/R$string;->txt_audio_title:I

    invoke-virtual {p0, v3}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    sget v0, Lcom/igrs/common/R$id;->tvMsg:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatTextView;

    .line 128
    sget v1, Lcom/igrs/common/R$string;->txt_audio_hint:I

    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenCaptureActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    sget v0, Lcom/igrs/medialib/R$id;->layout_main:I

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, ""

    const/4 v3, -0x2

    invoke-static {v0, v1, v3}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->snackbar:Lcom/google/android/material/snackbar/Snackbar;

    .line 130
    invoke-virtual {v0}, Lcom/google/android/material/snackbar/Snackbar;->getView()Landroid/view/View;

    move-result-object v0

    .line 131
    move-object v1, v0

    check-cast v1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;

    .line 132
    invoke-virtual {v1, v2, v5}, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;->addView(Landroid/view/View;I)V

    .line 133
    invoke-virtual {v0, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 135
    new-instance v1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;-><init>(II)V

    const/16 v2, 0x30

    .line 138
    iput v2, v1, Landroidx/appcompat/widget/LinearLayoutCompat$LayoutParams;->gravity:I

    .line 139
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    iget-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->snackbar:Lcom/google/android/material/snackbar/Snackbar;

    invoke-virtual {v0}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    return-void
.end method

.method private toStartRecorde()V
    .locals 5

    .line 145
    iget-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->snackbar:Lcom/google/android/material/snackbar/Snackbar;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Lcom/google/android/material/snackbar/Snackbar;->dismiss()V

    .line 148
    :cond_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getResultData()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 149
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    const-string v1, "createScreenCaptureIntent auto"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->stopService(Landroid/content/Intent;)Z

    .line 151
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->stopService(Landroid/content/Intent;)Z

    .line 152
    iget v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v1, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v1

    const/4 v2, -0x1

    const-string v3, "resultCode"

    const-string v4, "resultData"

    if-ne v0, v1, :cond_1

    .line 153
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 154
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getResultData()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 155
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 157
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 161
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 162
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v1, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    .line 164
    :cond_1
    iget v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v1, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 165
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 166
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getResultData()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 167
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "filePath"

    .line 168
    iget-object v2, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 175
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    goto :goto_1

    .line 177
    :cond_3
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    const-string v1, "createScreenCaptureIntent"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "media_projection"

    .line 178
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 179
    # AutoDoFix: на Android 14+ просим захват всего экрана, а не одного приложения
    invoke-static {v0}, Lcom/igrs/fix/CaptureLauncher;->createCaptureIntent(Landroid/media/projection/MediaProjectionManager;)Landroid/content/Intent;

    move-result-object v0

    iget v1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->REQUEST_MEDIA_PROJECTION:I

    invoke-virtual {p0, v0, v1}, Lcom/igrs/medialib/ScreenCaptureActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 181
    :goto_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->exitHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 3

    .line 278
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-------finish--isScreenRecord:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$onPermissions$0$com-igrs-medialib-ScreenCaptureActivity(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 95
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 96
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const/high16 p2, 0x10000000

    .line 97
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 98
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "package"

    invoke-static {v1, p2, v0}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 100
    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onPermissions$1$com-igrs-medialib-ScreenCaptureActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 103
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 104
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->toStartRecorde()V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 204
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 205
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-------onActivityResult-------requestCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " resultCode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " data:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->REQUEST_MEDIA_PROJECTION:I

    if-ne p1, v0, :cond_7

    .line 207
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    if-eqz p3, :cond_3

    .line 212
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    .line 214
    sget-object p1, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-------onActivityResult-----\u83b7\u5f97\u5f55\u5c4f\u6743\u9650\uff0c\u542f\u52a8Service\u8fdb\u884c\u5f55\u5236---data\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->stopService(Landroid/content/Intent;)Z

    .line 217
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->stopService(Landroid/content/Intent;)Z

    .line 218
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    const-string v1, "resultData"

    const-string v2, "resultCode"

    if-ne p1, v0, :cond_1

    .line 219
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 220
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 221
    invoke-virtual {p1, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 223
    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 227
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 228
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    .line 230
    :cond_1
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_2

    .line 231
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 232
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 233
    invoke-virtual {p1, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p2, "filePath"

    .line 234
    iget-object p3, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->filePath:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 236
    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 241
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    goto :goto_3

    .line 243
    :cond_3
    sget-object p1, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "-------data is null\uff1a"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 245
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_4

    .line 246
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_1

    .line 247
    :cond_4
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_5

    .line 248
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    .line 251
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    goto :goto_3

    .line 208
    :cond_6
    :goto_2
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    return-void

    :cond_7
    const/16 p2, 0x68

    if-ne p1, p2, :cond_8

    .line 254
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->toStartRecorde()V

    :cond_8
    :goto_3
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 186
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 187
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onConfigurationChanged newConfig="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 188
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->isChanged:Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 51
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # AutoDoFix: окно захвата открылось, уведомление больше не нужно
    invoke-static {p0}, Lcom/igrs/fix/CaptureLauncher;->cancel(Landroid/content/Context;)V

    .line 52
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "-------ScreenCaptureActivity-------onCreate--"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \nisExit:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 53
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \ngetResultData:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 55
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getResultData()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \nisScreenRecording:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 56
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "test:"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    sget p1, Lcom/igrs/medialib/R$layout;->activity_screencapture:I

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->setContentView(I)V

    .line 63
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "encoderType"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    .line 64
    sget p1, Lcom/igrs/medialib/R$id;->layout_main:I

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 65
    sget p1, Lcom/igrs/medialib/R$id;->layout_main:I

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 66
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 67
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Lcom/igrs/medialib/ScreenRecordManager;->isNeedAudio(Landroid/content/Context;Z)V

    goto :goto_0

    .line 68
    :cond_1
    iget p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->encoderType:I

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_2

    .line 69
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "filePath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->filePath:Ljava/lang/String;

    .line 71
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->onPermissions()V

    return-void

    .line 59
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->isExit:Z

    .line 285
    iget-object v0, p0, Lcom/igrs/medialib/ScreenCaptureActivity;->exitHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 286
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 287
    sget-object v0, Lcom/igrs/medialib/ScreenCaptureActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-------onDestroy--"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 193
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x457

    if-ne p1, p2, :cond_0

    .line 195
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenCaptureActivity;->toStartRecorde()V

    :cond_0
    return-void
.end method
