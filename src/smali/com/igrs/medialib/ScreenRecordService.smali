.class public Lcom/igrs/medialib/ScreenRecordService;
.super Landroid/app/Service;
.source "ScreenRecordService.java"


# instance fields
.field private final Lock_orientationChanged:Ljava/lang/Object;

.field private final MAX_SIZE_FALLBACK:[I

.field private OLDER_ORIENTATION:I

.field private ORIENTATION:I

.field private ORIENTATION_PORTRAIT:Z

.field private final TAG:Ljava/lang/String;

.field private angle:I

.field callback:Landroid/media/projection/MediaProjection$Callback;

.field private displayId:I

.field protected exitHandler:Landroid/os/Handler;

.field private final handler:Landroid/os/Handler;

.field private height:I

.field private imageView:Landroid/widget/ImageView;

.field private isAutoRotate:Z

.field private isExit:Z

.field private language:Ljava/lang/String;

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

.field private mediaProjection:Landroid/media/projection/MediaProjection;

.field private multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private volatile needRotate:Z

.field private rotationObserver:Landroid/database/ContentObserver;

.field private screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private surface:Landroid/view/Surface;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private width:I

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 59
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "ScreenRecordService"

    .line 64
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordService;->isExit:Z

    const/4 v1, 0x0

    .line 70
    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    .line 71
    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    const-string v1, "zh"

    .line 75
    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->language:Ljava/lang/String;

    .line 76
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    .line 78
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->displayId:I

    .line 80
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    const/4 v1, 0x1

    .line 288
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotate:Z

    .line 349
    new-instance v2, Landroid/os/Handler;

    new-instance v3, Lcom/igrs/medialib/ScreenRecordService$4;

    invoke-direct {v3, p0}, Lcom/igrs/medialib/ScreenRecordService$4;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->exitHandler:Landroid/os/Handler;

    .line 380
    new-instance v2, Lcom/igrs/medialib/ScreenRecordService$5;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenRecordService$5;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    iput-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x6

    new-array v2, v2, [I

    .line 433
    fill-array-data v2, :array_0

    iput-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->MAX_SIZE_FALLBACK:[I

    .line 582
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->Lock_orientationChanged:Ljava/lang/Object;

    .line 583
    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION_PORTRAIT:Z

    .line 584
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->OLDER_ORIENTATION:I

    .line 585
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION:I

    .line 673
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService$6;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/ScreenRecordService$6;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    .line 704
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService$7;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/ScreenRecordService$7;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    .line 927
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/medialib/ScreenRecordService$10;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/ScreenRecordService$10;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;

    return-void

    nop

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

.method static synthetic access$000(Lcom/igrs/medialib/ScreenRecordService;)I
    .locals 0

    .line 59
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    return p0
.end method

.method static synthetic access$002(Lcom/igrs/medialib/ScreenRecordService;I)I
    .locals 0

    .line 59
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    return p1
.end method

.method static synthetic access$100(Lcom/igrs/medialib/ScreenRecordService;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->checkNeedRotate()V

    return-void
.end method

.method static synthetic access$1000(Lcom/igrs/medialib/ScreenRecordService;Z)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/igrs/medialib/ScreenRecordService;->screen_change(Z)V

    return-void
.end method

.method static synthetic access$1100(Lcom/igrs/medialib/ScreenRecordService;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService;->isExit:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/igrs/medialib/ScreenRecordService;)Landroid/media/projection/MediaProjection;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/igrs/medialib/ScreenRecordService;Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/igrs/medialib/ScreenRecordService;)Landroid/hardware/display/VirtualDisplay;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/igrs/medialib/ScreenRecordService;Landroid/hardware/display/VirtualDisplay;)Landroid/hardware/display/VirtualDisplay;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/igrs/medialib/ScreenRecordService;)Landroid/view/Surface;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/igrs/medialib/ScreenRecordService;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/igrs/medialib/ScreenRecordService;)Landroid/widget/ImageView;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/igrs/medialib/ScreenRecordService;)Landroid/os/Handler;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/ScreenRecordService;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/ScreenRecordService;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotate:Z

    return p0
.end method

.method static synthetic access$302(Lcom/igrs/medialib/ScreenRecordService;Z)Z
    .locals 0

    .line 59
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotate:Z

    return p1
.end method

.method static synthetic access$400(Lcom/igrs/medialib/ScreenRecordService;)Ljava/lang/Object;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordService;->Lock_orientationChanged:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/medialib/ScreenRecordService;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION_PORTRAIT:Z

    return p0
.end method

.method static synthetic access$600(Lcom/igrs/medialib/ScreenRecordService;)I
    .locals 0

    .line 59
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService;->width:I

    return p0
.end method

.method static synthetic access$700(Lcom/igrs/medialib/ScreenRecordService;)I
    .locals 0

    .line 59
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService;->height:I

    return p0
.end method

.method static synthetic access$800(Lcom/igrs/medialib/ScreenRecordService;)I
    .locals 0

    .line 59
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordService;->displayId:I

    return p0
.end method

.method static synthetic access$802(Lcom/igrs/medialib/ScreenRecordService;I)I
    .locals 0

    .line 59
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordService;->displayId:I

    return p1
.end method

.method static synthetic access$900(Lcom/igrs/medialib/ScreenRecordService;I)Landroid/util/Size;
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/igrs/medialib/ScreenRecordService;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method

.method private audio()V
    .locals 8

    .line 854
    :try_start_0
    sget v0, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_OPUS_CHANNEL:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x10

    goto :goto_0

    :cond_0
    const/16 v0, 0xc

    :goto_0
    move v5, v0

    .line 855
    sget v0, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v2, 0x2

    invoke-static {v0, v5, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v7

    .line 856
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_1

    .line 860
    new-instance v0, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    invoke-direct {v0, v3}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;-><init>(Landroid/media/projection/MediaProjection;)V

    .line 861
    invoke-virtual {v0, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    const/4 v1, 0x4

    .line 862
    invoke-virtual {v0, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    const/16 v1, 0xe

    .line 863
    invoke-virtual {v0, v1}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->addMatchingUsage(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;

    .line 864
    invoke-virtual {v0}, Landroid/media/AudioPlaybackCaptureConfiguration$Builder;->build()Landroid/media/AudioPlaybackCaptureConfiguration;

    move-result-object v0

    .line 867
    new-instance v1, Landroid/media/AudioFormat$Builder;

    invoke-direct {v1}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 868
    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    sget v2, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    .line 869
    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 870
    invoke-virtual {v1, v5}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 871
    invoke-virtual {v1}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v1

    .line 873
    new-instance v2, Landroid/media/AudioRecord$Builder;

    invoke-direct {v2}, Landroid/media/AudioRecord$Builder;-><init>()V

    .line 874
    invoke-virtual {v2, v1}, Landroid/media/AudioRecord$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;

    move-result-object v1

    .line 875
    invoke-virtual {v1, v7}, Landroid/media/AudioRecord$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioRecord$Builder;

    move-result-object v1

    .line 876
    invoke-virtual {v1, v0}, Landroid/media/AudioRecord$Builder;->setAudioPlaybackCaptureConfig(Landroid/media/AudioPlaybackCaptureConfiguration;)Landroid/media/AudioRecord$Builder;

    move-result-object v0

    .line 877
    invoke-virtual {v0}, Landroid/media/AudioRecord$Builder;->build()Landroid/media/AudioRecord;

    move-result-object v0

    .line 878
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v1

    new-instance v2, Lcom/igrs/medialib/ScreenRecordService$9;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenRecordService$9;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    invoke-virtual {v1, v2}, Lcom/igrs/audio/OpusRecorder;->setDataListener(Lcom/igrs/audio/OpusRecorder$AudioDataListener;)V

    .line 886
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/igrs/audio/OpusRecorder;->start(Landroid/media/AudioRecord;)V

    goto :goto_1

    .line 888
    :cond_1
    new-instance v0, Landroid/media/AudioRecord;

    const/4 v3, 0x7

    sget v4, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v6, 0x2

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 889
    invoke-static {}, Lcom/igrs/medialib/AndroidBKRecorder;->getInstance()Lcom/igrs/medialib/AndroidBKRecorder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/igrs/medialib/AndroidBKRecorder;->start(Landroid/media/AudioRecord;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private checkNeedRotate()V
    .locals 5

    .line 334
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    .line 336
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    if-nez v1, :cond_0

    const-string v1, "window"

    .line 337
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    .line 339
    :cond_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 340
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    if-eqz v1, :cond_1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_1

    move v2, v3

    .line 342
    :cond_1
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    goto :goto_0

    :cond_2
    if-eq v1, v3, :cond_3

    const/4 v4, 0x3

    if-eq v1, v4, :cond_3

    move v2, v3

    .line 344
    :cond_3
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    .line 346
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNeedRotate:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " rotation:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " needRotate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordService"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private chooseMaxSizeFallback(Landroid/util/Size;)I
    .locals 5

    .line 436
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 437
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->MAX_SIZE_FALLBACK:[I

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
    .locals 5

    const-string v0, "window"

    .line 588
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 589
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 590
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 591
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 592
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 593
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 595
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

    const-string v3, "ScreenRecordService"

    invoke-static {v3, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x780

    if-nez p1, :cond_0

    move p1, v2

    .line 601
    :cond_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/igrs/medialib/ScreenRecordManager;->getDevType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    const/16 v0, 0x500

    if-eq p1, v0, :cond_2

    if-eq p1, v2, :cond_1

    const/16 v0, 0x3c0

    const/16 v1, 0x21c

    goto :goto_0

    :cond_1
    const/16 v1, 0x438

    move v0, v2

    goto :goto_0

    :cond_2
    const/16 v1, 0x2d0

    goto :goto_0

    :cond_3
    if-le v0, v1, :cond_4

    if-le v0, p1, :cond_5

    mul-int/2addr v1, p1

    .line 620
    div-int/2addr v1, v0

    move v0, p1

    goto :goto_0

    :cond_4
    if-le v1, p1, :cond_5

    mul-int/2addr v0, p1

    .line 627
    div-int/2addr v0, v1

    move v1, p1

    .line 635
    :cond_5
    :goto_0
    new-instance p1, Landroid/util/Size;

    invoke-direct {p1, v0, v1}, Landroid/util/Size;-><init>(II)V

    return-object p1
.end method

.method public static isAutoRotateEnabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 299
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "accelerometer_rotation"

    invoke-static {p0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    .line 302
    invoke-virtual {p0}, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V

    return v0
.end method

.method private registerNetworkConnectChangeReceiver()V
    .locals 3

    .line 364
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 365
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 366
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    .line 367
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 369
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    .line 370
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/igrs/medialib/ScreenRecordService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 375
    :cond_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/igrs/medialib/ScreenRecordService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_0
    return-void
.end method

.method private registerRotationObserver()V
    .locals 4

    .line 309
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService$3;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/igrs/medialib/ScreenRecordService$3;-><init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->rotationObserver:Landroid/database/ContentObserver;

    .line 318
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    .line 319
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService;->rotationObserver:Landroid/database/ContentObserver;

    .line 318
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private screen_change(Z)V
    .locals 1

    .line 845
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    return-void
.end method

.method private setDisplayFoldListener()V
    .locals 3

    const-string v0, "ScreenRecordService"

    const-string v1, "setDisplayFoldListener : "

    .line 244
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "display"

    .line 245
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 246
    new-instance v1, Lcom/igrs/medialib/ScreenRecordService$2;

    invoke-direct {v1, p0, v0}, Lcom/igrs/medialib/ScreenRecordService$2;-><init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/hardware/display/DisplayManager;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    return-void
.end method

.method private showFloatingWindow()V
    .locals 5

    .line 959
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 960
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->showFloatingWindow  canDrawOverlays:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordService"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 961
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 962
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 963
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    .line 964
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    .line 965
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

    .line 966
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    .line 967
    sget v1, Lcom/igrs/medialib/R$drawable;->ic_ul_desk:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 968
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 969
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 970
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 971
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method private startRec(FF)V
    .locals 20

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    const-string v4, "x"

    const-string v5, "virtualDisplay info:"

    const-string v6, "screen-mirror"

    const-string v7, "ScreenRecordService>----startRec err retry "

    const-string v8, "----startRec--rotation_change--- angle:"

    .line 448
    invoke-direct/range {p0 .. p0}, Lcom/igrs/medialib/ScreenRecordService;->checkNeedRotate()V

    .line 449
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 450
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    new-instance v10, Landroid/util/Size;

    float-to-int v13, v2

    float-to-int v14, v3

    invoke-direct {v10, v13, v14}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v0, v10}, Lcom/igrs/medialib/ScreenRecordManager;->setVideoSize(Landroid/util/Size;)V

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "ScreenRecordService->startRec->width:"

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " height:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " mediaProjection is null="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v11, v1, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-nez v11, :cond_0

    move v11, v9

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    :goto_0
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v15, "ScreenRecordService"

    invoke-static {v15, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmpg-float v11, v2, v0

    if-lez v11, :cond_9

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_1

    goto/16 :goto_6

    .line 455
    :cond_1
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getVirtualDisplay()Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v11, "ScreenRecordService->startRec->displayId:"

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v11, v1, Lcom/igrs/medialib/ScreenRecordService;->displayId:I

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " virtualDisplay:"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v11, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const/4 v11, 0x0

    if-eqz v0, :cond_2

    .line 462
    :try_start_0
    invoke-virtual {v0, v11}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object/from16 v16, v0

    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "310 Exception "

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Exception;->printStackTrace()V

    .line 468
    :cond_2
    :goto_1
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 469
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 470
    iput-object v11, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    .line 472
    :cond_3
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_8

    .line 475
    :try_start_1
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Lcom/igrs/medialib/ScreenRecordManager;->getSurface(FF)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 487
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " width:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",virtualDisplay is null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v2, :cond_4

    move v12, v9

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    :goto_2
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " surface:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 489
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-boolean v2, v1, Lcom/igrs/medialib/ScreenRecordService;->needRotate:Z

    iget v3, v1, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    invoke-virtual {v0, v2, v3, v13, v14}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 492
    :cond_5
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_7

    const-string v0, "ScreenRecordService>----startRec--start--createVirtualDisplay"

    .line 494
    invoke-static {v15, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    iget-object v11, v1, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lcom/igrs/medialib/ScreenRecordService;->displayId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v0, 0x1

    const/16 v16, 0x10

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    iget-object v3, v1, Lcom/igrs/medialib/ScreenRecordService;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    iget-object v4, v1, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v6, v15

    move v15, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    :try_start_3
    invoke-virtual/range {v11 .. v19}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 497
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v2}, Lcom/igrs/medialib/ScreenRecordManager;->setVirtualDisplay(Landroid/hardware/display/VirtualDisplay;)V

    .line 498
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_6

    const-string v0, "ScreenRecordService>----startRec--end--createVirtualDisplay virtualDisplay is null "

    .line 499
    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    goto :goto_3

    :cond_6
    const-string v0, "ScreenRecordService>----startRec--end--createVirtualDisplay"

    .line 502
    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v2}, Landroid/hardware/display/VirtualDisplay;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    move-object v6, v15

    const-string v0, "ScreenRecordService>----startRec--start--resize"

    .line 506
    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v13, v14, v9}, Landroid/hardware/display/VirtualDisplay;->resize(III)V

    const-string v0, "ScreenRecordService>----startRec--end--resize"

    .line 508
    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    iget-object v0, v1, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    iget-object v2, v1, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v2}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 511
    :goto_4
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->encodeStart()V

    goto/16 :goto_6

    :catch_1
    move-exception v0

    move-object v6, v15

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v6, v15

    .line 478
    new-instance v5, Landroid/util/Size;

    invoke-direct {v5, v13, v14}, Landroid/util/Size;-><init>(II)V

    invoke-direct {v1, v5}, Lcom/igrs/medialib/ScreenRecordService;->chooseMaxSizeFallback(Landroid/util/Size;)I

    move-result v5

    .line 479
    invoke-direct {v1, v5}, Lcom/igrs/medialib/ScreenRecordService;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v8

    .line 480
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " e:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\nfailedSize:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " retrySize:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 481
    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 480
    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v1, v0, v2}, Lcom/igrs/medialib/ScreenRecordService;->startRec(FF)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    return-void

    :catch_3
    move-exception v0

    .line 513
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 514
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->startRec->e:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService --cmd 15-->exitHandler "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    iget-boolean v0, v1, Lcom/igrs/medialib/ScreenRecordService;->isExit:Z

    if-nez v0, :cond_9

    .line 518
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 519
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_6

    :cond_8
    move-object v6, v15

    const-string v0, "ScreenRecordService->startRec->e: mediaProjection is null break"

    .line 524
    invoke-static {v6, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_6
    return-void
.end method

.method private unregisterRotationObserver()V
    .locals 2

    .line 326
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->rotationObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    .line 327
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->rotationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    .line 328
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->rotationObserver:Landroid/database/ContentObserver;

    :cond_0
    return-void
.end method


# virtual methods
.method public createNotificationChannel(Landroid/app/Service;Ljava/lang/String;I)V
    .locals 5

    const-string v0, "110"

    .line 899
    :try_start_0
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-virtual {p1}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 900
    invoke-virtual {p1}, Landroid/app/Service;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p1}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x10200000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x0

    const/high16 v4, 0x4000000

    .line 901
    invoke-static {p1, v3, v2, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 903
    invoke-virtual {v2, p3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p3

    .line 904
    invoke-virtual {p3, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 p3, 0x1

    .line 905
    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 906
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 908
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    const-string p2, "notification"

    .line 909
    invoke-virtual {p1, p2}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    .line 910
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "screencapture"

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 911
    invoke-virtual {p2, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 913
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    .line 914
    iput p3, p2, Landroid/app/Notification;->defaults:I

    const/16 p3, 0x6e

    .line 915
    invoke-virtual {p1, p3, p2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 917
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public isScreenHasKey(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "keyguard"

    .line 422
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 423
    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardSecure()Z

    move-result p1

    return p1
.end method

.method public isScreenLocked(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "keyguard"

    .line 428
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 429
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

    .line 640
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 641
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 642
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->Lock_orientationChanged:Ljava/lang/Object;

    monitor-enter v0

    .line 643
    :try_start_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    const-string v1, "ScreenRecordService"

    const-string v4, "ScreenRecordService ORIENTATION_LANDSCAPE"

    .line 644
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION_PORTRAIT:Z

    .line 646
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION:I

    goto :goto_0

    .line 647
    :cond_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    const-string v1, "ScreenRecordService"

    const-string v4, "ScreenRecordService ORIENTATION_PORTRAIT"

    .line 648
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION_PORTRAIT:Z

    .line 650
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION:I

    .line 652
    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 653
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_2

    # hmod: перезапуск кодировщика только при смене ориентации, размера или поворота экрана
    invoke-static {p0, p1}, Lcom/igrs/fix/ConfigGate;->needRestart(Landroid/app/Service;Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "ScreenRecordService"

    .line 654
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService ORIENTATION_PORTRAIT="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/igrs/medialib/ScreenRecordService;->OLDER_ORIENTATION:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->OLDER_ORIENTATION:I

    .line 656
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    invoke-direct {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v0

    const-string v1, "window"

    .line 657
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    .line 658
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v1, v0}, Lcom/igrs/medialib/ScreenRecordService;->startRec(FF)V

    .line 662
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenRecordService"

    .line 664
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService changeLanguage="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->language:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 666
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->language:Ljava/lang/String;

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 652
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onCreate()V
    .locals 5

    .line 105
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "\u6295\u5c4f\u4e2d..."

    .line 106
    sget v1, Lcom/igrs/medialib/R$drawable;->ic_ul_desk:I

    invoke-virtual {p0, p0, v0, v1}, Lcom/igrs/medialib/ScreenRecordService;->createNotificationChannel(Landroid/app/Service;Ljava/lang/String;I)V

    .line 107
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    const-string v1, "ScreenRecordService"

    if-nez v0, :cond_8

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 112
    :cond_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 113
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_1
    const-string v0, "android.permission.CHANGE_WIFI_MULTICAST_STATE"

    .line 116
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 117
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "wifi"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 119
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 120
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 121
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    .line 124
    :cond_2
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotateEnabled(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotate:Z

    const-string v0, "power"

    .line 126
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/16 v3, 0x1a

    const-string v4, "tag:ScreenRunning"

    .line 127
    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 128
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v0, "window"

    .line 129
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    move-result v3

    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    .line 130
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ScreenRecordService->onCreate :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " angle:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget v3, p0, Lcom/igrs/medialib/ScreenRecordService;->angle:I

    if-nez v3, :cond_3

    .line 132
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordService;->ORIENTATION_PORTRAIT:Z

    .line 135
    :cond_3
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v3}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v3, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x7f6

    .line 136
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 137
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 138
    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x33

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 139
    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x10528

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 145
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    .line 147
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 148
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 149
    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 151
    iget v0, v2, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->width:I

    .line 152
    iget v0, v2, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->height:I

    .line 154
    iget v2, p0, Lcom/igrs/medialib/ScreenRecordService;->width:I

    if-le v2, v0, :cond_4

    .line 156
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordService;->width:I

    .line 157
    iput v2, p0, Lcom/igrs/medialib/ScreenRecordService;->height:I

    .line 159
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService----------onCreate  dev:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/igrs/medialib/ScreenRecordService;->width:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/igrs/medialib/ScreenRecordService;->height:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    new-instance v0, Lcom/igrs/medialib/ScreenRecordService$1;

    invoke-direct {v0, p0, p0}, Lcom/igrs/medialib/ScreenRecordService$1;-><init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/content/Context;)V

    .line 217
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->canDetectOrientation()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "ScreenRecordService>----------mOrientationListener 1"

    .line 218
    invoke-static {v1, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    goto :goto_0

    :cond_5
    const-string v2, "ScreenRecordService>----------mOrientationListener 0"

    .line 221
    invoke-static {v1, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    .line 224
    :goto_0
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->registerNetworkConnectChangeReceiver()V

    .line 226
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 227
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_7

    .line 228
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_1

    .line 231
    :cond_6
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_7

    .line 233
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 239
    :catch_0
    :cond_7
    :goto_1
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->registerRotationObserver()V

    .line 240
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->setDisplayFoldListener()V

    return-void

    .line 108
    :cond_8
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService->onCreate sc isExit stopSelf "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->stopSelf()V

    return-void
.end method

.method public onDestroy()V
    .locals 9

    const-string v0, "----Display Count---  "

    const-string v1, "ScreenRecordService->onDestroy  virtualDisplay info:"

    const-string v2, "ScreenRecordService->onDestroy  virtualDisplay is null "

    .line 759
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ScreenRecordService->onDestroy start exitHandler "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ScreenRecordService"

    invoke-static {v4, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 760
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordService;->isExit:Z

    .line 761
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->unregisterRotationObserver()V

    .line 762
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/igrs/medialib/ScreenRecordService$8;

    invoke-direct {v6, p0}, Lcom/igrs/medialib/ScreenRecordService$8;-><init>(Lcom/igrs/medialib/ScreenRecordService;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 768
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 769
    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 770
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v5

    iget-object v5, v5, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 771
    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    if-eqz v5, :cond_0

    const-string v5, "ScreenRecordService->onDestroy  windowManager_displayView"

    .line 772
    invoke-static {v4, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    iget-object v8, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    invoke-interface {v5, v8}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 774
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->windowManager:Landroid/view/WindowManager;

    .line 775
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    .line 778
    :cond_0
    :try_start_0
    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v5, :cond_1

    .line 779
    invoke-virtual {p0, v5}, Lcom/igrs/medialib/ScreenRecordService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 780
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->screenBroadcastReceiver:Landroid/content/BroadcastReceiver;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v5

    .line 783
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 787
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {p0, v3}, Lcom/igrs/medialib/ScreenRecordService;->stopForeground(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 793
    :catch_1
    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService;->exitHandler:Landroid/os/Handler;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 795
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v7

    :goto_1
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v2, :cond_3

    .line 797
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v1}, Landroid/hardware/display/VirtualDisplay;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v1}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 799
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const-string v1, "ScreenRecordService->onDestroy  virtualDisplay release"

    .line 800
    invoke-static {v4, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "display"

    .line 801
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    const-string v2, "android.hardware.display.category.PRESENTATION"

    .line 802
    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v1

    .line 803
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    array-length v0, v1

    :goto_2
    if-ge v7, v0, :cond_3

    aget-object v2, v1, v7

    .line 805
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "----startRec-- Display name: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/Display;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " Display id: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :catch_2
    move-exception v0

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService->onDestroy  virtualDisplay e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 813
    :cond_3
    :try_start_3
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_4

    .line 814
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 815
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->surface:Landroid/view/Surface;

    const-string v0, "ScreenRecordService->onDestroy  surface "

    .line 816
    invoke-static {v4, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    .line 819
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService->onDestroy  surface e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 823
    :cond_4
    :goto_3
    :try_start_4
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_5

    .line 824
    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    .line 825
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    invoke-virtual {v0, v1}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    .line 826
    iput-object v6, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    const-string v0, "ScreenRecordService->onDestroy  mediaProjection "

    .line 827
    invoke-static {v4, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v0

    .line 830
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ScreenRecordService->onDestroy  mediaProjection e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 831
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 833
    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 834
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    .line 836
    :cond_6
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 837
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 839
    :cond_7
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "ScreenRecordService->onDestroy end\n"

    .line 840
    invoke-static {v4, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const-string p2, "resultData"

    .line 532
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "ScreenRecordService"

    if-eqz p3, :cond_2

    .line 533
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 534
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ScreenRecordService->onStartCommand->resultData:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string p2, "media_projection"

    .line 536
    invoke-virtual {p0, p2}, Lcom/igrs/medialib/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/projection/MediaProjectionManager;

    const/4 p3, -0x1

    .line 537
    invoke-virtual {p2, p3, p1}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 538
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    if-eqz p2, :cond_0

    .line 539
    iget-object p3, p0, Lcom/igrs/medialib/ScreenRecordService;->handler:Landroid/os/Handler;

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 541
    :cond_0
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenRecordService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string p1, "android.permission.RECORD_AUDIO"

    .line 542
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "\u6709\u58f0\u97f3\u6743\u9650"

    .line 543
    invoke-static {v2, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->audio()V

    .line 551
    :cond_1
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordService;->showFloatingWindow()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception p1

    .line 553
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 554
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ScreenRecordService->onStartCommand->e:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    .line 556
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService;->exitHandler:Landroid/os/Handler;

    const/4 p2, 0x1

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return v0

    :cond_2
    const-string p2, "width"

    .line 559
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 560
    iget-object p3, p0, Lcom/igrs/medialib/ScreenRecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-nez p3, :cond_3

    .line 561
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    .line 562
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 563
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    :cond_3
    const/high16 p3, 0x44340000    # 720.0f

    .line 566
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result p2

    const-string p3, "height"

    const/high16 v1, 0x44a00000    # 1280.0f

    .line 567
    invoke-virtual {p1, p3, v1}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result p1

    .line 568
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService exception width="

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ",height="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    iget p1, p1, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    invoke-direct {p0, p1}, Lcom/igrs/medialib/ScreenRecordService;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object p1

    .line 570
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->startRec(FF)V

    goto :goto_0

    :cond_4
    const-string p2, "setMoon"

    .line 572
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 573
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService;->setKeepScreen()V

    goto :goto_0

    :cond_5
    const-string p2, "notificationTitle"

    .line 574
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 575
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "notificationLogo"

    const/4 v1, 0x0

    .line 576
    invoke-virtual {p1, p3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 577
    invoke-virtual {p0, p0, p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->createNotificationChannel(Landroid/app/Service;Ljava/lang/String;I)V

    :cond_6
    :goto_0
    return v0
.end method

.method public setKeepScreen()V
    .locals 2

    const-string v0, "ScreenRecordService"

    const-string v1, "ScreenRecordService setKeepScreen"

    .line 84
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->imageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 86
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setKeepScreenOn(Z)V

    .line 88
    :cond_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 90
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 93
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 95
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method
