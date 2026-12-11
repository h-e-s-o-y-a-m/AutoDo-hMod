.class public Lcom/igrs/medialib/CheckDecodecHevc;
.super Ljava/lang/Object;
.source "CheckDecodecHevc.java"


# static fields
.field private static instance:Lcom/igrs/medialib/CheckDecodecHevc;


# instance fields
.field private SUPPORT_h265_KEY:Ljava/lang/String;

.field private TAG:Ljava/lang/String;

.field private isSupport:Z

.field private mMediaCodec:Landroid/media/MediaCodec;

.field private mMediaFormat:Landroid/media/MediaFormat;

.field private mime_type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "CheckDecodecHevc"

    .line 25
    iput-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->TAG:Ljava/lang/String;

    const-string v0, "video/hevc"

    .line 26
    iput-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mime_type:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    const-string v1, "support_h265_key"

    .line 29
    iput-object v1, p0, Lcom/igrs/medialib/CheckDecodecHevc;->SUPPORT_h265_KEY:Ljava/lang/String;

    .line 41
    sget-object v1, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->SUPPORT_h265_KEY:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/igrs/common/PreferenceUtils;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 45
    :try_start_0
    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mime_type:Ljava/lang/String;

    const/16 v3, 0x500

    const/16 v4, 0x2d0

    invoke-static {v2, v3, v4}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    iput-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v3, "color-format"

    const v4, 0x7f000789

    .line 46
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 47
    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v3, "max-input-size"

    const v4, 0x384000

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 49
    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mime_type:Ljava/lang/String;

    invoke-static {v2}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v2

    iput-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaCodec:Landroid/media/MediaCodec;

    .line 50
    iget-object v3, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaFormat:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4, v0}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 51
    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 52
    iput-boolean v1, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 54
    iget-object v3, p0, Lcom/igrs/medialib/CheckDecodecHevc;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exception:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    iput-boolean v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    .line 58
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 59
    iget-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 63
    :catch_1
    iget-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u68c0\u67e5\u662f\u5426\u652f\u6301h265  isSupport\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    iget-object v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->SUPPORT_h265_KEY:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    :goto_1
    invoke-virtual {v0, v2, v1}, Lcom/igrs/common/PreferenceUtils;->applyInt(Ljava/lang/String;I)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/medialib/CheckDecodecHevc;
    .locals 2

    .line 32
    const-class v0, Lcom/igrs/medialib/CheckDecodecHevc;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/CheckDecodecHevc;->instance:Lcom/igrs/medialib/CheckDecodecHevc;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lcom/igrs/medialib/CheckDecodecHevc;

    invoke-direct {v1}, Lcom/igrs/medialib/CheckDecodecHevc;-><init>()V

    sput-object v1, Lcom/igrs/medialib/CheckDecodecHevc;->instance:Lcom/igrs/medialib/CheckDecodecHevc;

    .line 36
    :cond_0
    sget-object v1, Lcom/igrs/medialib/CheckDecodecHevc;->instance:Lcom/igrs/medialib/CheckDecodecHevc;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 37
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public checkHevc()Z
    .locals 3

    .line 70
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    iget-object v1, p0, Lcom/igrs/medialib/CheckDecodecHevc;->SUPPORT_h265_KEY:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v2, v1

    .line 71
    :cond_0
    iput-boolean v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    .line 72
    iget-object v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u662f\u5426\u652f\u6301H265  isSupport\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-boolean v0, p0, Lcom/igrs/medialib/CheckDecodecHevc;->isSupport:Z

    return v0
.end method
