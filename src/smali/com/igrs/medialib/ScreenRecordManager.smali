.class public Lcom/igrs/medialib/ScreenRecordManager;
.super Ljava/lang/Object;
.source "ScreenRecordManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;,
        Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;
    }
.end annotation


# static fields
.field private static instance:Lcom/igrs/medialib/ScreenRecordManager;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private angle:I

.field private bitType:I

.field private context:Landroid/content/Context;

.field private devType:I

.field private encodeError:I

.field private encodeHeight:F

.field private encodeThread:Lcom/igrs/medialib/EncodeThread;

.field private encodeWidth:F

.field private encoderType:I

.field private filePath:Ljava/lang/String;

.field private isExit:Z

.field public isRecordAudio:Z

.field public isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isSystem:Z

.field public maxFps:I

.field private mime_type:I

.field private needRotate:Z

.field private olderAudioVolume:I

.field private remoteScreenSize:Landroid/util/Size;

.field private resultData:Landroid/content/Intent;

.field private screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

.field public screenRecordSize:I

.field private screenSize:Landroid/util/Size;

.field surface:Landroid/view/Surface;

.field public tempBaseline:I

.field public tempProfileHigh:I

.field public tempProfileMain:I

.field public tempProfilesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/media/MediaCodecInfo$CodecProfileLevel;",
            ">;"
        }
    .end annotation
.end field

.field private videoSize:Landroid/util/Size;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;


# direct methods
.method private constructor <init>()V
    .locals 5

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ScreenRecordManager"

    .line 35
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->TAG:Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    const/16 v2, 0x780

    .line 47
    iput v2, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    const/16 v3, 0x3c

    .line 48
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordManager;->maxFps:I

    .line 49
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->resultData:Landroid/content/Intent;

    .line 50
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 51
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    .line 53
    new-instance v0, Landroid/util/Size;

    const/4 v3, 0x1

    invoke-direct {v0, v3, v3}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenSize:Landroid/util/Size;

    .line 67
    new-instance v0, Landroid/util/Size;

    const/16 v4, 0x5a0

    invoke-direct {v0, v2, v4}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->remoteScreenSize:Landroid/util/Size;

    .line 73
    new-instance v0, Landroid/util/Size;

    const/16 v4, 0x438

    invoke-direct {v0, v2, v4}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->videoSize:Landroid/util/Size;

    .line 91
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    .line 97
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    .line 98
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    .line 99
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    .line 101
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeError:I

    .line 107
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    .line 108
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordManager;->mime_type:I

    .line 111
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->angle:I

    .line 112
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->needRotate:Z

    .line 122
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encoderType:I

    .line 172
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->olderAudioVolume:I

    .line 210
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->devType:I

    .line 155
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_0

    move v1, v3

    :cond_0
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/ScreenRecordManager;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeError:I

    return p0
.end method

.method static synthetic access$002(Lcom/igrs/medialib/ScreenRecordManager;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeError:I

    return p1
.end method

.method static synthetic access$008(Lcom/igrs/medialib/ScreenRecordManager;)I
    .locals 2

    .line 33
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeError:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeError:I

    return v0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/ScreenRecordManager;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/ScreenRecordManager;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    return p0
.end method

.method public static getInstance()Lcom/igrs/medialib/ScreenRecordManager;
    .locals 2

    .line 143
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager;->instance:Lcom/igrs/medialib/ScreenRecordManager;

    if-nez v0, :cond_1

    .line 144
    const-class v0, Lcom/igrs/medialib/ScreenRecordManager;

    monitor-enter v0

    .line 145
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/ScreenRecordManager;->instance:Lcom/igrs/medialib/ScreenRecordManager;

    if-nez v1, :cond_0

    .line 146
    new-instance v1, Lcom/igrs/medialib/ScreenRecordManager;

    invoke-direct {v1}, Lcom/igrs/medialib/ScreenRecordManager;-><init>()V

    sput-object v1, Lcom/igrs/medialib/ScreenRecordManager;->instance:Lcom/igrs/medialib/ScreenRecordManager;

    .line 148
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 150
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager;->instance:Lcom/igrs/medialib/ScreenRecordManager;

    return-object v0
.end method


# virtual methods
.method public encodePause(Z)V
    .locals 1

    .line 473
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 474
    invoke-virtual {v0, p1}, Lcom/igrs/medialib/EncodeThread;->setPause(Z)V

    :cond_0
    return-void
.end method

.method public encodeStart()V
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 469
    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread;->start()V

    :cond_0
    return-void
.end method

.method public getBitType()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    return v0
.end method

.method public getBrightness()I
    .locals 8

    const-string v0, "ScreenRecordManager"

    const-string v1, "brightness screen_brightness="

    .line 391
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_brightness"

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    .line 392
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "config_screenBrightnessSettingMaximum"

    const-string v5, "integer"

    const-string v6, "android"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 393
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    .line 394
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    int-to-float v6, v2

    const v7, 0x40233333    # 2.55f

    div-float/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " id="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " max="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    if-eqz v0, :cond_0

    .line 398
    invoke-interface {v0, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->brightness_change(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v2

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getBrightness(Z)I
    .locals 8

    const-string v0, "ScreenRecordManager"

    const-string v1, "screen_brightness"

    const-string v2, "brightness screen_brightness="

    .line 375
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v3

    .line 376
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "config_screenBrightnessSettingMaximum"

    const-string v6, "integer"

    const-string v7, "android"

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 377
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 378
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    int-to-float v3, v3

    const v7, 0x40233333    # 2.55f

    div-float v7, v3, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " max="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float/2addr v3, v4

    int-to-float v4, v5

    div-float/2addr v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    if-eqz p1, :cond_0

    add-int/lit8 v3, v3, 0xa

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v3, -0xa

    .line 381
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    mul-int/lit8 v0, v3, 0x64

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public getDevType()I
    .locals 1

    .line 207
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->devType:I

    return v0
.end method

.method public getEncoderType()I
    .locals 1

    .line 115
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encoderType:I

    return v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteScreenSize()Landroid/util/Size;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->remoteScreenSize:Landroid/util/Size;

    return-object v0
.end method

.method public getResultData()Landroid/content/Intent;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->resultData:Landroid/content/Intent;

    return-object v0
.end method

.method public getRotationChange()V
    .locals 5

    .line 579
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    iget-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->needRotate:Z

    iget v2, p0, Lcom/igrs/medialib/ScreenRecordManager;->angle:I

    iget v3, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeWidth:F

    float-to-int v3, v3

    iget v4, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeHeight:F

    float-to-int v4, v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->rotation_change(ZIII)V

    return-void
.end method

.method public getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    return-object v0
.end method

.method public getScreenSize()Landroid/util/Size;
    .locals 3

    .line 159
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 160
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 161
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 162
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 163
    new-instance v0, Landroid/util/Size;

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v2, v1}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenSize:Landroid/util/Size;

    return-object v0
.end method

.method public getScreenStateChange()V
    .locals 5

    .line 548
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    if-nez v0, :cond_0

    return-void

    .line 551
    :cond_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 552
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    .line 553
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "keyguard"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 556
    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v2

    .line 557
    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v1

    .line 558
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BaseService rev cmd 13->isScreenOn:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " hasPwd:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " isLock:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz v0, :cond_3

    .line 560
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    const/4 v3, 0x4

    invoke-interface {v0, v3}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    const/4 v0, 0x6

    if-eqz v2, :cond_2

    if-eqz v1, :cond_1

    .line 563
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto :goto_0

    .line 565
    :cond_1
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    invoke-interface {v1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto :goto_0

    .line 568
    :cond_2
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    invoke-interface {v1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto :goto_0

    .line 571
    :cond_3
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    :goto_0
    return-void
.end method

.method public declared-synchronized getSurface(FF)Landroid/view/Surface;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 410
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread;->onDestroy()V

    .line 412
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread;->interrupt()V

    const/4 v0, 0x0

    .line 413
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    .line 415
    :cond_0
    new-instance v0, Lcom/igrs/medialib/EncodeThread;

    invoke-direct {v0}, Lcom/igrs/medialib/EncodeThread;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    const-string v0, "ScreenRecordManager"

    const-string v1, "ScreenRecordService->start encode"

    .line 416
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    new-instance v1, Lcom/igrs/medialib/ScreenRecordManager$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$1;-><init>(Lcom/igrs/medialib/ScreenRecordManager;FF)V

    invoke-virtual {v0, v1}, Lcom/igrs/medialib/EncodeThread;->setEncoderCallback(Lcom/igrs/medialib/EncodeThread$EncoderCallback;)V

    .line 460
    iget-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    if-eqz v0, :cond_1

    .line 461
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    float-to-int v2, p1

    float-to-int v3, p2

    iget v4, p0, Lcom/igrs/medialib/ScreenRecordManager;->maxFps:I

    const/4 v5, 0x1

    iget v6, p0, Lcom/igrs/medialib/ScreenRecordManager;->mime_type:I

    invoke-virtual/range {v1 .. v6}, Lcom/igrs/medialib/EncodeThread;->prepareEncoder(IIIII)Landroid/view/Surface;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 463
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    float-to-int v1, p1

    float-to-int v2, p2

    iget v3, p0, Lcom/igrs/medialib/ScreenRecordManager;->maxFps:I

    iget v4, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    iget v5, p0, Lcom/igrs/medialib/ScreenRecordManager;->mime_type:I

    invoke-virtual/range {v0 .. v5}, Lcom/igrs/medialib/EncodeThread;->prepareEncoder(IIIII)Landroid/view/Surface;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getVideoSize()Landroid/util/Size;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->videoSize:Landroid/util/Size;

    return-object v0
.end method

.method public getVirtualDisplay()Landroid/hardware/display/VirtualDisplay;
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object v0
.end method

.method public isExit()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    return v0
.end method

.method public isNeedAudio(Landroid/content/Context;Z)V
    .locals 0

    .line 180
    iput-boolean p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 181
    invoke-static {p1, p2}, Lcom/igrs/audio/AudioHelper;->setAudioMute(Landroid/content/Context;Z)V

    return-void
.end method

.method public isNeedAudio(Z)V
    .locals 1

    .line 175
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 176
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    invoke-static {p1, v0}, Lcom/igrs/audio/AudioHelper;->setAudioMute(Landroid/content/Context;Z)V

    return-void
.end method

.method public isSystem()Z
    .locals 1

    .line 169
    iget-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    return v0
.end method

.method public requestBitrate(I)V
    .locals 2

    .line 356
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordManager->requestBitrate bitRate:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordManager"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 359
    invoke-virtual {v0, p1}, Lcom/igrs/medialib/EncodeThread;->requestBitrate(I)V

    :cond_0
    return-void
.end method

.method public requestKey()V
    .locals 2

    const-string v0, "ScreenRecordManager"

    const-string v1, "ScreenRecordManager->requestKey"

    .line 349
    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread;->requestKey()V

    :cond_0
    return-void
.end method

.method public rotation_change(ZIII)V
    .locals 1

    .line 537
    iput p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->angle:I

    .line 538
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->needRotate:Z

    int-to-float v0, p4

    .line 539
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeHeight:F

    int-to-float v0, p3

    .line 540
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeWidth:F

    .line 541
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    if-eqz v0, :cond_0

    .line 542
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->rotation_change(ZIII)V

    :cond_0
    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->context:Landroid/content/Context;

    return-void
.end method

.method public setDevType(I)V
    .locals 0

    .line 213
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->devType:I

    return-void
.end method

.method public setEncoderType(I)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->encoderType:I

    return-void
.end method

.method public setFilePath(Ljava/lang/String;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->filePath:Ljava/lang/String;

    return-void
.end method

.method public setMimeType(I)V
    .locals 0

    .line 185
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->mime_type:I

    return-void
.end method

.method public setMoon()V
    .locals 4

    .line 315
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v2

    const-class v3, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "setMoon"

    .line 316
    invoke-virtual {v1, v2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 315
    invoke-virtual {v0, v1}, Landroid/app/Application;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public setNotification(Ljava/lang/String;I)V
    .locals 4

    .line 479
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v2

    const-class v3, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "notificationTitle"

    .line 480
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "notificationLogo"

    .line 481
    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 479
    invoke-virtual {v0, p1}, Landroid/app/Application;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public setPause(Z)V
    .locals 2

    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordManager->setPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordManager"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_0

    .line 366
    invoke-virtual {v0, p1}, Lcom/igrs/medialib/EncodeThread;->setPause(Z)V

    :cond_0
    return-void
.end method

.method public setRemoteScreenSize(II)V
    .locals 1

    .line 70
    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, p1, p2}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->remoteScreenSize:Landroid/util/Size;

    return-void
.end method

.method public setResultData(Landroid/content/Intent;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->resultData:Landroid/content/Intent;

    .line 82
    :try_start_0
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p1}, Landroid/hardware/display/VirtualDisplay;->release()V

    const/4 p1, 0x0

    .line 84
    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenRecordManager;->setVirtualDisplay(Landroid/hardware/display/VirtualDisplay;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public setScreenRecordCallback(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;)V
    .locals 0

    .line 492
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    return-void
.end method

.method public setVideoSize(Landroid/util/Size;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->videoSize:Landroid/util/Size;

    return-void
.end method

.method public setVirtualDisplay(Landroid/hardware/display/VirtualDisplay;)V
    .locals 0

    .line 500
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-void
.end method

.method public start(II)V
    .locals 1

    const/16 v0, 0x780

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    .line 197
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x500

    if-ne p1, v0, :cond_1

    const/4 v0, 0x2

    .line 199
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    .line 201
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    :goto_0
    const/4 v0, 0x0

    .line 203
    invoke-virtual {p0, p1, p2, v0}, Lcom/igrs/medialib/ScreenRecordManager;->start(IIZ)V

    return-void
.end method

.method public start(IIIIZ)V
    .locals 2

    .line 274
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordManager;->stop()V

    .line 277
    :cond_0
    invoke-virtual {p0, p1}, Lcom/igrs/medialib/ScreenRecordManager;->setEncoderType(I)V

    .line 278
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 279
    iput p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    .line 280
    iput p3, p0, Lcom/igrs/medialib/ScreenRecordManager;->maxFps:I

    .line 281
    iput p4, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    .line 282
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz p2, :cond_1

    .line 283
    invoke-virtual {p2}, Landroid/hardware/display/VirtualDisplay;->release()V

    const/4 p2, 0x0

    .line 284
    iput-object p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 286
    :cond_1
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    .line 287
    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result p2

    const/high16 p3, 0x30000000

    if-ne p1, p2, :cond_3

    .line 288
    iput-boolean p5, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 289
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    if-eqz p1, :cond_2

    .line 290
    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 291
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 292
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 293
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    .line 296
    :cond_2
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    const-class p5, Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-direct {p2, p4, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/fix/CaptureLauncher;->start(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    .line 298
    :cond_3
    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_5

    .line 299
    iget-boolean p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    const-string p4, "filePath"

    if-eqz p2, :cond_4

    .line 300
    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 301
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->filePath:Ljava/lang/String;

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 302
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 304
    :cond_4
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    new-instance p5, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-direct {p5, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 305
    invoke-virtual {p5, p3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p3

    const-string p5, "encoderType"

    .line 306
    invoke-virtual {p3, p5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    iget-object p3, p0, Lcom/igrs/medialib/ScreenRecordManager;->filePath:Ljava/lang/String;

    .line 307
    invoke-virtual {p1, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 304
    invoke-static {p2, p1}, Lcom/igrs/fix/CaptureLauncher;->start(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public start(IIIZ)V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordManager;->stop()V

    .line 244
    :cond_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 245
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    .line 246
    iput p2, p0, Lcom/igrs/medialib/ScreenRecordManager;->maxFps:I

    .line 247
    iput p3, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    .line 248
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz p1, :cond_1

    .line 249
    invoke-virtual {p1}, Landroid/hardware/display/VirtualDisplay;->release()V

    const/4 p1, 0x0

    .line 250
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 252
    :cond_1
    iput-boolean p4, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 253
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isSystem:Z

    if-eqz p1, :cond_2

    .line 254
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    .line 255
    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 256
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 257
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 258
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object p2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    .line 261
    :cond_2
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    .line 262
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    const-class p4, Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p3, 0x30000000

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/fix/CaptureLauncher;->start(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public start(IIZ)V
    .locals 1

    const/16 v0, 0x780

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    .line 225
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x500

    if-ne p1, v0, :cond_1

    const/4 v0, 0x2

    .line 227
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    .line 229
    iput v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    .line 231
    :goto_0
    iget v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->bitType:I

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/igrs/medialib/ScreenRecordManager;->start(IIIZ)V

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 322
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/ScreenRecordManager;->stop(I)V

    return-void
.end method

.method public stop(I)V
    .locals 3

    const/4 p1, 0x1

    .line 326
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isExit:Z

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordManager->stop------"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "stop"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordManager"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    iget-boolean v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 329
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/igrs/audio/AudioHelper;->setAudioMute(Landroid/content/Context;Z)V

    .line 331
    :cond_0
    iput-boolean v1, p0, Lcom/igrs/medialib/ScreenRecordManager;->isRecordAudio:Z

    .line 332
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 333
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    if-eqz v0, :cond_1

    .line 334
    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread;->onDestroy()V

    const/4 v0, 0x0

    .line 335
    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->encodeThread:Lcom/igrs/medialib/EncodeThread;

    .line 337
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_2

    .line 338
    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 340
    :cond_2
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iput v1, v0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    .line 341
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iput v1, v0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    .line 342
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iput v1, v0, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    .line 343
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 344
    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x780

    const/16 v2, 0x438

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager;->remoteScreenSize:Landroid/util/Size;

    .line 345
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordManager;->mime_type:I

    return-void
.end method
