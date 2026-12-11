.class public Lcom/igrs/medialib/ScreenRecordService_sys;
.super Landroid/app/Service;
.source "ScreenRecordService_sys.java"


# instance fields
.field private final Lock_orientationChanged:Ljava/lang/Object;

.field private final MAX_SIZE_FALLBACK:[I

.field private OLDER_ORIENTATION:I

.field private ORIENTATION:I

.field private ORIENTATION_PORTRAIT:Z

.field private final TAG:Ljava/lang/String;

.field private displayManager:Landroid/hardware/display/DisplayManager;

.field protected exitHandler:Landroid/os/Handler;

.field private final handler:Landroid/os/Handler;

.field private height:I

.field private imageView:Landroid/widget/ImageView;

.field private isExit:Z

.field private language:Ljava/lang/String;

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

.field private screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private surface:Landroid/view/Surface;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private width:I

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 48
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "ScreenRecordService_sys"

    .line 50
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    .line 59
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->isExit:Z

    .line 61
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    .line 62
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    const-string v0, "zh"

    .line 65
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->language:Ljava/lang/String;

    .line 195
    new-instance v0, Landroid/os/Handler;

    new-instance v2, Lcom/igrs/medialib/ScreenRecordService_sys$2;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$2;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;)V

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->exitHandler:Landroid/os/Handler;

    .line 225
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService_sys$3;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$3;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 278
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->MAX_SIZE_FALLBACK:[I

    .line 388
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->Lock_orientationChanged:Ljava/lang/Object;

    .line 389
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION_PORTRAIT:Z

    .line 390
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->OLDER_ORIENTATION:I

    const/4 v0, 0x1

    .line 391
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION:I

    .line 457
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService_sys$4;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$4;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    .line 597
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/medialib/ScreenRecordService_sys$6;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$6;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->handler:Landroid/os/Handler;

    return-void

    :array_0
    .array-data 4
        0x780
        0x6fc
        0x640
        0x500
        0x400
        0x320
    .end array-data
.end method

.method static synthetic access$000(Lcom/igrs/medialib/ScreenRecordService_sys;)Ljava/lang/Object;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->Lock_orientationChanged:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/ScreenRecordService_sys;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION_PORTRAIT:Z

    return p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/ScreenRecordService_sys;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->width:I

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/ScreenRecordService_sys;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->height:I

    return p0
.end method

.method static synthetic access$400(Lcom/igrs/medialib/ScreenRecordService_sys;Z)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/igrs/medialib/ScreenRecordService_sys;->screen_change(Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/igrs/medialib/ScreenRecordService_sys;)Landroid/widget/ImageView;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/medialib/ScreenRecordService_sys;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->isExit:Z

    return p0
.end method

.method static synthetic access$700(Lcom/igrs/medialib/ScreenRecordService_sys;)Landroid/os/Handler;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private audio()V
    .locals 8

    const-string v0, "bufferSize:"

    .line 569
    :try_start_0
    sget v1, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_OPUS_CHANNEL:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/16 v1, 0x10

    goto :goto_0

    :cond_0
    const/16 v1, 0xc

    :goto_0
    move v5, v1

    .line 570
    sget v1, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v2, 0x2

    invoke-static {v1, v5, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v7

    const-string v1, "ScreenRecordService_sys"

    .line 571
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    new-instance v0, Landroid/media/AudioRecord;

    const/16 v3, 0x8

    sget v4, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v6, 0x2

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 574
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    iget-boolean v1, v1, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    if-eqz v1, :cond_1

    .line 575
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v1

    new-instance v2, Lcom/igrs/medialib/ScreenRecordService_sys$5;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$5;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;)V

    invoke-virtual {v1, v2}, Lcom/igrs/audio/OpusRecorder;->setDataListener(Lcom/igrs/audio/OpusRecorder$AudioDataListener;)V

    .line 583
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/igrs/audio/OpusRecorder;->start(Landroid/media/AudioRecord;)V

    goto :goto_1

    .line 585
    :cond_1
    invoke-static {}, Lcom/igrs/medialib/AndroidBKRecorder;->getInstance()Lcom/igrs/medialib/AndroidBKRecorder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/igrs/medialib/AndroidBKRecorder;->start(Landroid/media/AudioRecord;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private chooseMaxSizeFallback(Landroid/util/Size;)I
    .locals 5

    .line 281
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 282
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->MAX_SIZE_FALLBACK:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ge v4, p1, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private getScreenRecordSize(I)Landroid/util/Size;
    .locals 4

    const-string v0, "window"

    .line 394
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 395
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 396
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 397
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 398
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 399
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 401
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService onConfigurationChanged maxSize="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " width="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",height="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ScreenRecordService_sys"

    invoke-static {v3, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-le v0, v1, :cond_0

    if-le v0, p1, :cond_1

    mul-int/2addr v1, p1

    .line 407
    div-int/2addr v1, v0

    goto :goto_0

    :cond_0
    if-le v1, p1, :cond_1

    mul-int/2addr v0, p1

    .line 414
    div-int/2addr v0, v1

    move v1, p1

    :cond_1
    move p1, v0

    .line 421
    :goto_0
    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, p1, v1}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method private registerNetworkConnectChangeReceiver()V
    .locals 3

    .line 209
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 210
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 211
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    .line 212
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 214
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    .line 215
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/igrs/medialib/ScreenRecordService_sys;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 220
    :cond_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_0
    return-void
.end method

.method private screen_change(Z)V
    .locals 1

    .line 559
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    return-void
.end method

.method private showFloatingWindow()V
    .locals 5

    .line 629
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->showFloatingWindow  canDrawOverlays:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordService_sys"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 630
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 631
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 632
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 633
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    .line 634
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    .line 635
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ScreenRecordService->showFloatingWindow init width:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " height:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    .line 637
    sget v1, Lcom/igrs/medialib/R$drawable;->ic_ul_desk:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 638
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 639
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 640
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 641
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method private startRec(FF)V
    .locals 12

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->startRec->width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ScreenRecordService_sys"

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmpg-float v3, p1, v0

    if-lez v3, :cond_8

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "window"

    .line 297
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 298
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ScreenRecordService>----startRec--rotation_change--- angle:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " width:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 300
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    float-to-int v3, p1

    float-to-int v4, p2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v0, v3, v4}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 302
    :cond_1
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getVirtualDisplay()Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 304
    invoke-virtual {v0, v1}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 306
    :cond_2
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 307
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 308
    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    .line 311
    :cond_3
    :try_start_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/igrs/medialib/ScreenRecordManager;->getSurface(FF)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 322
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_4

    .line 324
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_5

    const-string v0, "ScreenRecordService>----startRec--start--createVirtualDisplay"

    .line 325
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    const-string v4, "mediaProjection"

    float-to-int v5, p1

    float-to-int v6, p2

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    const/16 v9, 0x10

    iget-object v10, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    iget-object v11, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->exitHandler:Landroid/os/Handler;

    invoke-virtual/range {v3 .. v11}, Landroid/hardware/display/DisplayManager;->createVirtualDisplay(Ljava/lang/String;IIILandroid/view/Surface;ILandroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    goto :goto_0

    :cond_4
    const-string v0, "ScreenRecordService->startRec->e: displayManager is null break"

    .line 329
    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_5
    :goto_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setVirtualDisplay(Landroid/hardware/display/VirtualDisplay;)V

    .line 333
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_6

    const-string p1, "ScreenRecordService>----startRec--end--createVirtualDisplay virtualDisplay is null "

    .line 334
    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->isExit:Z

    if-nez p1, :cond_7

    .line 336
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 337
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_1

    :cond_6
    const-string v0, "ScreenRecordService>----startRec--!=null start"

    .line 341
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 343
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    float-to-int p1, p1

    float-to-int p2, p2

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Landroid/hardware/display/VirtualDisplay;->resize(III)V

    .line 344
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->encodeStart()V

    const-string p1, "ScreenRecordService>----startRec--!=null end"

    .line 345
    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 349
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ScreenRecordService->startRec->e:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " hashCode:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->isExit:Z

    if-nez p1, :cond_7

    .line 351
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 352
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_7
    :goto_1
    return-void

    :catch_1
    move-exception v0

    .line 313
    new-instance v1, Landroid/util/Size;

    float-to-int v3, p1

    float-to-int v4, p2

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-direct {p0, v1}, Lcom/igrs/medialib/ScreenRecordService_sys;->chooseMaxSizeFallback(Landroid/util/Size;)I

    move-result v1

    .line 314
    invoke-direct {p0, v1}, Lcom/igrs/medialib/ScreenRecordService_sys;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v3

    .line 315
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ScreenRecordService>----startRec err retry "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " e:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nfailedSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " retrySize:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 316
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 315
    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-direct {p0, p1, p2}, Lcom/igrs/medialib/ScreenRecordService_sys;->startRec(FF)V

    :cond_8
    :goto_2
    return-void
.end method


# virtual methods
.method public isScreenHasKey(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "keyguard"

    .line 267
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 268
    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardSecure()Z

    move-result p1

    return p1
.end method

.method public isScreenLocked(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "keyguard"

    .line 273
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 274
    invoke-virtual {p1}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result p1

    return p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    .line 426
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 427
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->Lock_orientationChanged:Ljava/lang/Object;

    monitor-enter v0

    .line 428
    :try_start_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    const-string v1, "ScreenRecordService_sys"

    const-string v4, "ScreenRecordService ORIENTATION_LANDSCAPE"

    .line 429
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION_PORTRAIT:Z

    .line 431
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION:I

    goto :goto_0

    .line 432
    :cond_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    const-string v1, "ScreenRecordService_sys"

    const-string v4, "ScreenRecordService ORIENTATION_PORTRAIT"

    .line 433
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION_PORTRAIT:Z

    .line 435
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION:I

    .line 437
    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 439
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->OLDER_ORIENTATION:I

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION:I

    if-eq v0, v1, :cond_2

    .line 441
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->OLDER_ORIENTATION:I

    .line 442
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    invoke-direct {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v0

    .line 443
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v1, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->startRec(FF)V

    .line 447
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenRecordService_sys"

    .line 449
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService changeLanguage="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->language:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 451
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->language:Ljava/lang/String;

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 437
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onCreate()V
    .locals 7

    .line 89
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 90
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    const-string v1, " "

    const-string v2, "ScreenRecordService_sys"

    if-nez v0, :cond_7

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "power"

    .line 96
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/16 v3, 0x1a

    const-string v4, "tag:ScreenRunning"

    .line 97
    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 98
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 99
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 100
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v4, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v4}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_1
    const-string v0, "window"

    .line 103
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Display;->getRotation()I

    move-result v4

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ScreenRecordService->onCreate :"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " angle:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v4, :cond_2

    .line 106
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->ORIENTATION_PORTRAIT:Z

    :cond_2
    const-string v1, "display"

    .line 109
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 111
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x7f6

    .line 112
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 113
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 114
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x33

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 115
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x28

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 117
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    .line 119
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 120
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 121
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 123
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->width:I

    .line 124
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->height:I

    .line 126
    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->width:I

    if-le v1, v0, :cond_3

    .line 128
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->width:I

    .line 129
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->height:I

    .line 131
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService----------onCreate  dev:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService_sys$1;

    invoke-direct {v0, p0, p0}, Lcom/igrs/medialib/ScreenRecordService_sys$1;-><init>(Lcom/igrs/medialib/ScreenRecordService_sys;Landroid/content/Context;)V

    .line 171
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->canDetectOrientation()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "ScreenRecordService>----------mOrientationListener 1"

    .line 172
    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    goto :goto_0

    :cond_4
    const-string v1, "ScreenRecordService>----------mOrientationListener 0"

    .line 175
    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    .line 178
    :goto_0
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->registerNetworkConnectChangeReceiver()V

    .line 180
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 181
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_6

    .line 182
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_1

    .line 185
    :cond_5
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_6

    .line 187
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    :goto_1
    return-void

    .line 91
    :cond_7
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->onCreate sc  stopSelf isExit:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->onCreate sc  stopSelf isScreenRecording:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v3

    iget-object v3, v3, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->stopSelf()V

    return-void
.end method

.method public onDestroy()V
    .locals 7

    const-string v0, "ScreenRecordService->onDestroy  virtualDisplay is null "

    .line 505
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService->onDestroy start exitHandler "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScreenRecordService_sys"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 506
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->isExit:Z

    .line 507
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/audio/OpusRecorder;->stop()V

    .line 508
    invoke-static {}, Lcom/igrs/medialib/AndroidBKRecorder;->getInstance()Lcom/igrs/medialib/AndroidBKRecorder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/medialib/AndroidBKRecorder;->stop()V

    .line 509
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v3

    iget-object v3, v3, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 510
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    if-eqz v3, :cond_0

    const-string v3, "ScreenRecordService->onDestroy  windowManager_displayView"

    .line 511
    invoke-static {v2, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    iget-object v6, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    invoke-interface {v3, v6}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 513
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->windowManager:Landroid/view/WindowManager;

    .line 514
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    .line 517
    :cond_0
    :try_start_0
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v3, :cond_1

    .line 518
    invoke-virtual {p0, v3}, Lcom/igrs/medialib/ScreenRecordService_sys;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 519
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 522
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 525
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordService_sys;->stopForeground(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 528
    :catch_1
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->exitHandler:Landroid/os/Handler;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 532
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v4

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_3

    .line 534
    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 535
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const-string v0, "ScreenRecordService->onDestroy  virtualDisplay "

    .line 536
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 539
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->onDestroy  virtualDisplay e:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 544
    :cond_3
    :goto_2
    :try_start_3
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_4

    .line 545
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 546
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->surface:Landroid/view/Surface;

    const-string v0, "ScreenRecordService->onDestroy  surface "

    .line 547
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    .line 550
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->onDestroy  surface e:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 553
    :cond_4
    :goto_3
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "ScreenRecordService->onDestroy end\n"

    .line 554
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const-string p2, "ScreenRecordService_sys"

    const/4 p3, 0x2

    .line 364
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService_sys;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 365
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->audio()V

    .line 366
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->showFloatingWindow()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "width"

    .line 374
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x44340000    # 720.0f

    .line 375
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v0

    const-string v1, "height"

    const/high16 v2, 0x44a00000    # 1280.0f

    .line 376
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result p1

    .line 377
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService exception width="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    invoke-direct {p0, v0, p1}, Lcom/igrs/medialib/ScreenRecordService_sys;->startRec(FF)V

    goto :goto_0

    :cond_0
    const-string p2, "setMoon"

    .line 379
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 380
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService_sys;->setKeepScreen()V

    goto :goto_0

    :cond_1
    const-string p2, "notificationTitle"

    .line 381
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 382
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const-string p2, "notificationLogo"

    const/4 v0, 0x0

    .line 383
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    :cond_2
    :goto_0
    return p3

    :catch_0
    move-exception p1

    .line 368
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->onStartCommand->e:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    .line 371
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->exitHandler:Landroid/os/Handler;

    const/4 p2, 0x1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return p3
.end method

.method public setKeepScreen()V
    .locals 2

    const-string v0, "ScreenRecordService_sys"

    const-string v1, "ScreenRecordService setKeepScreen"

    .line 68
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->imageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 70
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setKeepScreenOn(Z)V

    .line 72
    :cond_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 74
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 77
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 79
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method
