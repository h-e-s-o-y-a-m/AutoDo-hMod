.class public Lcom/igrs/medialib/ScreenRecordMP4Service_sys;
.super Landroid/app/Service;
.source "ScreenRecordMP4Service_sys.java"


# instance fields
.field private final Lock_orientationChanged:Ljava/lang/Object;

.field private final MAX_SIZE_FALLBACK:[I

.field private OLDER_ORIENTATION:I

.field private ORIENTATION:I

.field private ORIENTATION_PORTRAIT:Z

.field private final TAG:Ljava/lang/String;

.field private displayManager:Landroid/hardware/display/DisplayManager;

.field protected exitHandler:Landroid/os/Handler;

.field private filePath:Ljava/lang/String;

.field private final handler:Landroid/os/Handler;

.field private height:I

.field private imageView:Landroid/widget/ImageView;

.field private isExit:Z

.field private language:Ljava/lang/String;

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mMediaRecorder:Landroid/media/MediaRecorder;

.field mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

.field private surface:Landroid/view/Surface;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private width:I

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "ScreenRecordMP4Service_sys"

    .line 47
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    .line 56
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->isExit:Z

    .line 58
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    .line 59
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    const-string v0, "zh"

    .line 62
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->language:Ljava/lang/String;

    const-string v0, ""

    .line 64
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->filePath:Ljava/lang/String;

    .line 147
    new-instance v0, Landroid/os/Handler;

    new-instance v2, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;

    invoke-direct {v2, p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;-><init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->exitHandler:Landroid/os/Handler;

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 160
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->MAX_SIZE_FALLBACK:[I

    .line 310
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->Lock_orientationChanged:Ljava/lang/Object;

    .line 311
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION_PORTRAIT:Z

    .line 312
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->OLDER_ORIENTATION:I

    const/4 v0, 0x1

    .line 313
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION:I

    .line 376
    new-instance v0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;-><init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    .line 469
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;-><init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->handler:Landroid/os/Handler;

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

.method static synthetic access$000(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/media/MediaRecorder;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->isExit:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/os/Handler;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private chooseMaxSizeFallback(Landroid/util/Size;)I
    .locals 5

    .line 163
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 164
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->MAX_SIZE_FALLBACK:[I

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

.method private cleanup()V
    .locals 1

    .line 406
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 407
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 408
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 409
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    const/4 v0, 0x0

    .line 410
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private getScreenRecordSize(I)Landroid/util/Size;
    .locals 4

    const-string v0, "window"

    .line 316
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 317
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 318
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 319
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 320
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 321
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 323
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onConfigurationChanged maxSize="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " width="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",height="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordMP4Service_sys"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x500

    if-eq p1, v0, :cond_1

    const/16 v0, 0x780

    if-eq p1, v0, :cond_0

    const/16 v0, 0x3c0

    const/16 p1, 0x21c

    goto :goto_0

    :cond_0
    const/16 p1, 0x438

    goto :goto_0

    :cond_1
    const/16 p1, 0x2d0

    .line 340
    :goto_0
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v0, p1}, Landroid/util/Size;-><init>(II)V

    return-object v1
.end method

.method private setupMediaRecorder(FF)V
    .locals 4

    .line 244
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "filePath:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordMP4Service_sys"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 247
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_0

    .line 249
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    goto :goto_0

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 256
    :goto_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 257
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 259
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 260
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 263
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 264
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/high16 p2, 0x500000

    invoke-virtual {p1, p2}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 265
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/16 p2, 0x1e

    invoke-virtual {p1, p2}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 267
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const p2, 0xac44

    invoke-virtual {p1, p2}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 268
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const p2, 0x1f400

    invoke-virtual {p1, p2}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 269
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1, v2}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 272
    :try_start_0
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 274
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "MediaRecorder prepare failed:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->cleanup()V

    :goto_1
    return-void
.end method

.method private showFloatingWindow()V
    .locals 5

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showFloatingWindow  canDrawOverlays:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordMP4Service_sys"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 503
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 504
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 505
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    .line 506
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    .line 507
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "showFloatingWindow init width:"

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

    .line 508
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    .line 509
    sget v1, Lcom/igrs/medialib/R$drawable;->ic_ul_desk:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 510
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 511
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 512
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method private startRec(FF)V
    .locals 12

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startRec->width:"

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

    const-string v2, "ScreenRecordMP4Service_sys"

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-direct {p0, p1, p2}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->setupMediaRecorder(FF)V

    const/4 v0, 0x0

    cmpg-float v3, p1, v0

    if-lez v3, :cond_8

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "window"

    .line 180
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 181
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "----startRec--rotation_change--- angle:"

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

    .line 182
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 183
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    float-to-int v3, p1

    float-to-int v4, p2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v0, v3, v4}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 185
    :cond_1
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getVirtualDisplay()Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 187
    invoke-virtual {v0, v1}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 189
    :cond_2
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 190
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 191
    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    .line 194
    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 205
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_4

    .line 207
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_5

    const-string v0, "----startRec--start--createVirtualDisplay"

    .line 208
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    const-string v4, "mediaProjection"

    float-to-int v5, p1

    float-to-int v6, p2

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    const/16 v9, 0x10

    iget-object v10, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mVirtualDisplayCallback:Landroid/hardware/display/VirtualDisplay$Callback;

    iget-object v11, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->exitHandler:Landroid/os/Handler;

    invoke-virtual/range {v3 .. v11}, Landroid/hardware/display/DisplayManager;->createVirtualDisplay(Ljava/lang/String;IIILandroid/view/Surface;ILandroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    goto :goto_0

    :cond_4
    const-string v0, "startRec->e: displayManager is null break"

    .line 212
    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    :cond_5
    :goto_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setVirtualDisplay(Landroid/hardware/display/VirtualDisplay;)V

    .line 216
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_6

    const-string p1, "----startRec--end--createVirtualDisplay virtualDisplay is null "

    .line 217
    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->isExit:Z

    if-nez p1, :cond_7

    .line 219
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 220
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_1

    :cond_6
    const-string v0, "---startRec--!=null start"

    .line 224
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 226
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    float-to-int p1, p1

    float-to-int p2, p2

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Landroid/hardware/display/VirtualDisplay;->resize(III)V

    .line 227
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->start()V

    const-string p1, "---startRec--!=null end"

    .line 228
    invoke-static {v2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 231
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 232
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "startRec->e:"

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

    .line 233
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->isExit:Z

    if-nez p1, :cond_7

    .line 234
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 235
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_7
    :goto_1
    return-void

    :catch_1
    move-exception v0

    .line 196
    new-instance v1, Landroid/util/Size;

    float-to-int v3, p1

    float-to-int v4, p2

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-direct {p0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->chooseMaxSizeFallback(Landroid/util/Size;)I

    move-result v1

    .line 197
    invoke-direct {p0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v3

    .line 198
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "----startRec err retry "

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

    .line 199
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

    .line 198
    invoke-static {v2, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    .line 345
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 346
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->Lock_orientationChanged:Ljava/lang/Object;

    monitor-enter v0

    .line 347
    :try_start_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    const-string v1, "ScreenRecordMP4Service_sys"

    const-string v4, "ORIENTATION_LANDSCAPE"

    .line 348
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    iput-boolean v2, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION_PORTRAIT:Z

    .line 350
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION:I

    goto :goto_0

    .line 351
    :cond_0
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    const-string v1, "ScreenRecordMP4Service_sys"

    const-string v4, "ORIENTATION_PORTRAIT"

    .line 352
    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION_PORTRAIT:Z

    .line 354
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION:I

    .line 356
    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->OLDER_ORIENTATION:I

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION:I

    if-eq v0, v1, :cond_2

    .line 360
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->OLDER_ORIENTATION:I

    .line 361
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    invoke-direct {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getScreenRecordSize(I)Landroid/util/Size;

    move-result-object v0

    .line 362
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v1, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->startRec(FF)V

    .line 366
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenRecordMP4Service_sys"

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "changeLanguage="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->language:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 370
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->language:Ljava/lang/String;

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 356
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onCreate()V
    .locals 7

    .line 88
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 89
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    const-string v1, " "

    const-string v2, "ScreenRecordMP4Service_sys"

    if-nez v0, :cond_6

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "power"

    .line 95
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/16 v3, 0x1a

    const-string v4, "tag:ScreenRunning"

    .line 96
    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 97
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 98
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 99
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    sget-object v4, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_MP4_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {v0, v4}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    .line 101
    :cond_1
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->mMediaRecorder:Landroid/media/MediaRecorder;

    const-string v0, "window"

    .line 103
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Display;->getRotation()I

    move-result v4

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onCreate :"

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
    iput-boolean v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->ORIENTATION_PORTRAIT:Z

    :cond_2
    const-string v1, "display"

    .line 109
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 111
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x7f6

    .line 112
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 113
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 114
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x33

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 115
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x28

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 117
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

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

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->width:I

    .line 124
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->height:I

    .line 126
    iget v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->width:I

    if-le v1, v0, :cond_3

    .line 128
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->width:I

    .line 129
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->height:I

    .line 132
    :cond_3
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 133
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_5

    .line 134
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 137
    :cond_4
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_5

    .line 139
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    :goto_0
    return-void

    .line 90
    :cond_6
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onCreate sc  stopSelf isExit:"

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

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onCreate sc  stopSelf isScreenRecording:"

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

    .line 92
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->stopSelf()V

    return-void
.end method

.method public onDestroy()V
    .locals 7

    const-string v0, ">onDestroy  virtualDisplay is null "

    .line 420
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ">onDestroy start exitHandler "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScreenRecordMP4Service_sys"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 421
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->isExit:Z

    .line 422
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v3

    iget-object v3, v3, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 423
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->cleanup()V

    .line 424
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    if-eqz v3, :cond_0

    const-string v3, "ScreenRecordService->onDestroy  windowManager_displayView"

    .line 425
    invoke-static {v2, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    iget-object v6, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    invoke-interface {v3, v6}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 427
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->windowManager:Landroid/view/WindowManager;

    .line 428
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    .line 431
    :cond_0
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->stopForeground(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    :catch_0
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->exitHandler:Landroid/os/Handler;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 438
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_2

    .line 440
    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 441
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    const-string v0, "onDestroy  virtualDisplay "

    .line 442
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 445
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy  virtualDisplay e:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 450
    :cond_2
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 451
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 452
    iput-object v5, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->surface:Landroid/view/Surface;

    const-string v0, "onDestroy  surface "

    .line 453
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 456
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy  surface e:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 459
    :cond_3
    :goto_2
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "onDestroy end\n"

    .line 460
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const-string p2, "ScreenRecordMP4Service_sys"

    const-string p3, "filePath"

    .line 283
    invoke-virtual {p1, p3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {p1, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->filePath:Ljava/lang/String;

    :cond_0
    const/4 p3, 0x2

    .line 287
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 288
    invoke-direct {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->showFloatingWindow()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "width"

    .line 296
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x44340000    # 720.0f

    .line 297
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v0

    const-string v1, "height"

    const/high16 v2, 0x44a00000    # 1280.0f

    .line 298
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result p1

    .line 299
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exception width="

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

    .line 300
    invoke-direct {p0, v0, p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->startRec(FF)V

    goto :goto_0

    :cond_1
    const-string p2, "setMoon"

    .line 301
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 302
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->setKeepScreen()V

    goto :goto_0

    :cond_2
    const-string p2, "notificationTitle"

    .line 303
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 304
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const-string p2, "notificationLogo"

    const/4 v0, 0x0

    .line 305
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    :cond_3
    :goto_0
    return p3

    :catch_0
    move-exception p1

    .line 290
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStartCommand->e:"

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

    .line 292
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager;->setResultData(Landroid/content/Intent;)V

    .line 293
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->exitHandler:Landroid/os/Handler;

    const/4 p2, 0x1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return p3
.end method

.method public setKeepScreen()V
    .locals 2

    const-string v0, "ScreenRecordMP4Service_sys"

    const-string v1, "setKeepScreen"

    .line 67
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->imageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 69
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setKeepScreenOn(Z)V

    .line 71
    :cond_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->get_moon()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 73
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 76
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    .line 78
    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method
