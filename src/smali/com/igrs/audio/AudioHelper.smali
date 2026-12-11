.class public Lcom/igrs/audio/AudioHelper;
.super Ljava/lang/Object;
.source "AudioHelper.java"


# static fields
.field private static TAG:Ljava/lang/String; = "AudioHelper"

.field private static isRecover:Z = false

.field private static olderVolume:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 12
    sget-object v0, Lcom/igrs/audio/AudioHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()I
    .locals 1

    .line 12
    sget v0, Lcom/igrs/audio/AudioHelper;->olderVolume:I

    return v0
.end method

.method public static getAudioVolume(Landroid/content/Context;)I
    .locals 1

    :try_start_0
    const-string v0, "audio"

    .line 139
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_0

    const/4 v0, 0x3

    .line 142
    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getAudioVolume(Landroid/content/Context;Z)I
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "audio"

    .line 152
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_2

    .line 156
    const-class v1, Landroid/media/AudioManager;

    const-string v2, "getStreamMaxVolume"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    aput-object v4, v3, v0

    invoke-static {v1, v2, v3}, Lcom/igrs/audio/AudioHelper;->isMethodExist(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    .line 158
    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/16 v1, 0x64

    .line 160
    :goto_0
    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    int-to-double p0, p0

    mul-double/2addr p0, v2

    int-to-double v0, v1

    div-double/2addr p0, v0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr p0, v0

    double-to-int p0, p0

    :cond_1
    return p0

    :catch_0
    :cond_2
    return v0
.end method

.method public static varargs isMethodExist(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 171
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static setAudioMute(Landroid/content/Context;Z)V
    .locals 8

    const-string v0, "\u9759\u97f3\u8bbe\u7f6e setAudioMute isStreamMute="

    :try_start_0
    const-string v1, "audio"

    .line 28
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    if-eqz v1, :cond_2

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    .line 32
    invoke-static {p0}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result p1

    sput p1, Lcom/igrs/audio/AudioHelper;->olderVolume:I

    .line 35
    const-class p1, Landroid/media/AudioManager;

    const-string v4, "getStreamMinVolume"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Integer;

    aput-object v7, v6, v3

    invoke-static {p1, v4, v6}, Lcom/igrs/audio/AudioHelper;->isMethodExist(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 37
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    const/16 v4, -0x64

    .line 39
    invoke-virtual {v1, v2, v4, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 40
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v3

    .line 41
    invoke-virtual {v1, v2, v5}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 42
    sget-object v2, Lcom/igrs/audio/AudioHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ",minVolume="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ,currentVolume="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v0, Lcom/igrs/audio/AudioHelper;->olderVolume:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v3, :cond_2

    .line 44
    sput-boolean v5, Lcom/igrs/audio/AudioHelper;->isRecover:Z

    .line 45
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/igrs/audio/AudioHelper$1;

    invoke-direct {v0, v1, p0}, Lcom/igrs/audio/AudioHelper$1;-><init>(Landroid/media/AudioManager;Landroid/content/Context;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 70
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_1

    :cond_1
    const/16 p1, 0x64

    .line 75
    invoke-virtual {v1, v2, p1, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 76
    invoke-virtual {v1, v2, v3}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 77
    sget-boolean p1, Lcom/igrs/audio/AudioHelper;->isRecover:Z

    if-eqz p1, :cond_2

    .line 78
    sput-boolean v3, Lcom/igrs/audio/AudioHelper;->isRecover:Z

    .line 79
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/igrs/audio/AudioHelper$2;

    invoke-direct {v0, p0}, Lcom/igrs/audio/AudioHelper$2;-><init>(Landroid/content/Context;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 93
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method

.method public static setAudioVolume(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "audio"

    .line 18
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_0

    const/4 v0, 0x3

    const/4 v1, 0x4

    .line 21
    invoke-virtual {p0, v0, p1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    :cond_0
    return-void
.end method

.method public static setAudioVolume(Landroid/content/Context;Z)V
    .locals 8

    :try_start_0
    const-string v0, "audio"

    .line 107
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_6

    .line 111
    const-class v1, Landroid/media/AudioManager;

    const-string v2, "getStreamMaxVolume"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lcom/igrs/audio/AudioHelper;->isMethodExist(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    .line 113
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    .line 115
    :goto_0
    invoke-static {p0}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result v1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    int-to-double v6, v0

    mul-double/2addr v6, v2

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v6, v2

    .line 116
    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    if-ne v0, v1, :cond_1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    if-nez v1, :cond_2

    if-nez p1, :cond_2

    return-void

    :cond_2
    if-eqz p1, :cond_3

    add-int/2addr v2, v1

    goto :goto_1

    :cond_3
    sub-int v2, v1, v2

    :goto_1
    if-lt v2, v0, :cond_4

    goto :goto_2

    :cond_4
    move v0, v2

    :goto_2
    if-gtz v0, :cond_5

    goto :goto_3

    :cond_5
    move v5, v0

    .line 130
    :goto_3
    invoke-static {p0, v5}, Lcom/igrs/audio/AudioHelper;->setAudioVolume(Landroid/content/Context;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    return-void
.end method
