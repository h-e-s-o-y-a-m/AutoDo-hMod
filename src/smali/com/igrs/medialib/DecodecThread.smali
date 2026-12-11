.class public Lcom/igrs/medialib/DecodecThread;
.super Lcom/igrs/medialib/BaseDecodecThread;
.source "DecodecThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/DecodecThread$DecodeInputThread;,
        Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;
    }
.end annotation


# static fields
.field public static debug_di_count:I

.field public static debug_do_count:I

.field public static debug_h_count:I

.field public static debug_q_count:I


# instance fields
.field private final TAG:Ljava/lang/String;

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field private dev_id:Ljava/lang/String;

.field private findFirstKey:Z

.field private h264_has_time:Z

.field private height:I

.field private isChangedSize:Z

.field private isError:Z

.field private isRunning:Z

.field private lockedBuff:Ljava/lang/Object;

.field private mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

.field private mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

.field private mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private mMediaCodec:Landroid/media/MediaCodec;

.field private mMediaFormat:Landroid/media/MediaFormat;

.field private mSurface:Landroid/view/Surface;

.field private mime_type:Ljava/lang/String;

.field private tempBuffer:[B

.field private tempCount:I

.field private tempHeight:I

.field private tempWidth:I

.field private final timeoutUs:J

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 62
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread"

    .line 17
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->TAG:Ljava/lang/String;

    const-string v0, "video/avc"

    .line 18
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread;->h264_has_time:Z

    const/4 v1, 0x0

    .line 28
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    .line 32
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    const-wide/16 v2, 0xa

    .line 34
    iput-wide v2, p0, Lcom/igrs/medialib/DecodecThread;->timeoutUs:J

    const/16 v2, 0x780

    .line 38
    iput v2, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    const/16 v2, 0x438

    .line 39
    iput v2, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    .line 55
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread;->lockedBuff:Ljava/lang/Object;

    .line 56
    iput v1, p0, Lcom/igrs/medialib/DecodecThread;->tempWidth:I

    .line 57
    iput v1, p0, Lcom/igrs/medialib/DecodecThread;->tempHeight:I

    .line 58
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread;->isError:Z

    .line 59
    iput v1, p0, Lcom/igrs/medialib/DecodecThread;->tempCount:I

    .line 619
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread;->isChangedSize:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/LinkedBlockingQueue;Landroid/view/Surface;Ljava/lang/String;Ljava/lang/String;ZLcom/igrs/medialib/DecoderCallback;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;",
            "Landroid/view/Surface;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/igrs/medialib/DecoderCallback;",
            ")V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread"

    .line 17
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->TAG:Ljava/lang/String;

    const-string v1, "video/avc"

    .line 18
    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    const/4 v1, 0x1

    .line 19
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread;->h264_has_time:Z

    const/4 v2, 0x0

    .line 28
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    .line 32
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    const-wide/16 v3, 0xa

    .line 34
    iput-wide v3, p0, Lcom/igrs/medialib/DecodecThread;->timeoutUs:J

    const/16 v3, 0x780

    .line 38
    iput v3, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    const/16 v3, 0x438

    .line 39
    iput v3, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    .line 55
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/igrs/medialib/DecodecThread;->lockedBuff:Ljava/lang/Object;

    .line 56
    iput v2, p0, Lcom/igrs/medialib/DecodecThread;->tempWidth:I

    .line 57
    iput v2, p0, Lcom/igrs/medialib/DecodecThread;->tempHeight:I

    .line 58
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread;->isError:Z

    .line 59
    iput v2, p0, Lcom/igrs/medialib/DecodecThread;->tempCount:I

    .line 619
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread;->isChangedSize:Z

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DecodecThread  mime_type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h264_has_time:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iput-object p4, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    .line 69
    iput-boolean p5, p0, Lcom/igrs/medialib/DecodecThread;->h264_has_time:Z

    .line 70
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 71
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread;->mSurface:Landroid/view/Surface;

    .line 72
    iput-object p3, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    .line 73
    iput-object p6, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 74
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x500

    .line 75
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    const/16 p1, 0x2d0

    .line 76
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    :cond_0
    return-void
.end method

.method static synthetic access$1000(Lcom/igrs/medialib/DecodecThread;)I
    .locals 0

    .line 15
    iget p0, p0, Lcom/igrs/medialib/DecodecThread;->tempHeight:I

    return p0
.end method

.method static synthetic access$1002(Lcom/igrs/medialib/DecodecThread;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->tempHeight:I

    return p1
.end method

.method static synthetic access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/igrs/medialib/DecodecThread;)I
    .locals 0

    .line 15
    iget p0, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    return p0
.end method

.method static synthetic access$1202(Lcom/igrs/medialib/DecodecThread;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    return p1
.end method

.method static synthetic access$1300(Lcom/igrs/medialib/DecodecThread;)I
    .locals 0

    .line 15
    iget p0, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    return p0
.end method

.method static synthetic access$1302(Lcom/igrs/medialib/DecodecThread;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    return p1
.end method

.method static synthetic access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/igrs/medialib/DecodecThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread;->isChangedSize:Z

    return p0
.end method

.method static synthetic access$1502(Lcom/igrs/medialib/DecodecThread;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->isChangedSize:Z

    return p1
.end method

.method static synthetic access$1602(Lcom/igrs/medialib/DecodecThread;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->tempCount:I

    return p1
.end method

.method static synthetic access$200(Lcom/igrs/medialib/DecodecThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    return-object p0
.end method

.method static synthetic access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/medialib/DecodecThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    return p0
.end method

.method static synthetic access$502(Lcom/igrs/medialib/DecodecThread;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    return p1
.end method

.method static synthetic access$600(Lcom/igrs/medialib/DecodecThread;)[B
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread;->tempBuffer:[B

    return-object p0
.end method

.method static synthetic access$602(Lcom/igrs/medialib/DecodecThread;[B)[B
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread;->tempBuffer:[B

    return-object p1
.end method

.method static synthetic access$700(Lcom/igrs/medialib/DecodecThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread;->isError:Z

    return p0
.end method

.method static synthetic access$702(Lcom/igrs/medialib/DecodecThread;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->isError:Z

    return p1
.end method

.method static synthetic access$800(Lcom/igrs/medialib/DecodecThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread;->h264_has_time:Z

    return p0
.end method

.method static synthetic access$900(Lcom/igrs/medialib/DecodecThread;)I
    .locals 0

    .line 15
    iget p0, p0, Lcom/igrs/medialib/DecodecThread;->tempWidth:I

    return p0
.end method

.method static synthetic access$902(Lcom/igrs/medialib/DecodecThread;I)I
    .locals 0

    .line 15
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->tempWidth:I

    return p1
.end method


# virtual methods
.method public onDestroy()V
    .locals 5

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "H264Decoder->destroy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DecodecThread"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 240
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    .line 241
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    const/4 v0, 0x0

    .line 242
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->tempBuffer:[B

    .line 245
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    if-eqz v2, :cond_0

    .line 247
    :try_start_0
    invoke-virtual {v2}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->interrupt()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 249
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder->mDecodeInputThread->destroy e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 252
    :goto_0
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    .line 254
    :cond_0
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    if-eqz v2, :cond_1

    .line 256
    :try_start_1
    invoke-virtual {v2}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->interrupt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 258
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder->mDecodeOutputThread->destroy e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 261
    :goto_1
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    .line 264
    :cond_1
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v2, :cond_2

    .line 267
    :try_start_2
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V

    .line 269
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v2

    .line 272
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder->mMediaCodec->destroy e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 275
    :goto_2
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    .line 277
    :cond_2
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    const-string v0, "H264Decoder->destroy end"

    .line 278
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public reset()V
    .locals 0

    return-void
.end method

.method public declared-synchronized reset(II)V
    .locals 6

    const-string v0, "H264Decoder->mMediaCodec->destroy e:"

    const-string v1, "H264Decoder Decoder->reset "

    const-string v2, "H264Decoder->destroy "

    const-string v3, "H264Decoder ->reset() "

    monitor-enter p0

    :try_start_0
    const-string v4, "DecodecThread"

    .line 178
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " size="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " mSurface sValid:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread;->mSurface:Landroid/view/Surface;

    invoke-virtual {v5}, Landroid/view/Surface;->isValid()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ",width="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ",height="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    .line 180
    iput p2, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    .line 181
    rem-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 182
    iput p1, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    .line 184
    :cond_0
    rem-int/lit8 p1, p2, 0x2

    if-eqz p1, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 185
    iput p2, p0, Lcom/igrs/medialib/DecodecThread;->height:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :try_start_1
    const-string p1, "DecodecThread"

    .line 188
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 189
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    .line 190
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    .line 191
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    .line 193
    :try_start_2
    invoke-virtual {p1}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->interrupt()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 195
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 197
    :goto_0
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    .line 199
    :cond_2
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_3

    .line 201
    :try_start_4
    invoke-virtual {p1}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->interrupt()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_1
    move-exception p1

    .line 203
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 205
    :goto_1
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    .line 207
    :cond_3
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz p1, :cond_4

    .line 210
    :try_start_6
    invoke-virtual {p1}, Landroid/media/MediaCodec;->flush()V

    .line 211
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->stop()V

    .line 213
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_2

    :catch_2
    move-exception p1

    :try_start_7
    const-string v2, "DecodecThread"

    .line 216
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 219
    :goto_2
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    .line 222
    :cond_4
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread;->start()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_3

    :catch_3
    move-exception p1

    .line 225
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p2, "DecodecThread"

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " try drest e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz p1, :cond_5

    const/4 p2, -0x1

    .line 228
    invoke-virtual {p1, p2}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 231
    :cond_5
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setIsChangeSize(Z)V
    .locals 0

    .line 622
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread;->isChangedSize:Z

    return-void
.end method

.method public start()V
    .locals 11

    const-string v0, "video/avc"

    const-string v1, "DecodecThread"

    const-string v2, "H264Decoder->start "

    const-string v3, "H264Decoder->start width:"

    const-string v4, "H264Decoder->start mime_type:"

    const/4 v5, 0x0

    .line 83
    iput-boolean v5, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    .line 84
    iput-boolean v5, p0, Lcom/igrs/medialib/DecodecThread;->findFirstKey:Z

    .line 85
    sput v5, Lcom/igrs/medialib/DecodecThread;->debug_di_count:I

    .line 86
    sput v5, Lcom/igrs/medialib/DecodecThread;->debug_h_count:I

    .line 87
    sput v5, Lcom/igrs/medialib/DecodecThread;->debug_q_count:I

    .line 88
    sput v5, Lcom/igrs/medialib/DecodecThread;->debug_do_count:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 90
    :try_start_0
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->mSurface:Landroid/view/Surface;

    if-eqz v8, :cond_2

    .line 95
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    iget v9, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    iget v10, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    invoke-static {v8, v9, v10}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v8

    iput-object v8, p0, Lcom/igrs/medialib/DecodecThread;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v9, "color-format"

    const v10, 0x7f000789

    .line 98
    invoke-virtual {v8, v9, v10}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 100
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 102
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v8, "low-latency"

    invoke-virtual {v4, v8, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 104
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/igrs/medialib/DecodecThread;->width:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",height:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/igrs/medialib/DecodecThread;->height:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    iput-boolean v6, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    .line 107
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    invoke-static {v3}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v3

    iput-object v3, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    .line 108
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->mSurface:Landroid/view/Surface;

    invoke-virtual {v3, v4, v8, v7, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 109
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 111
    :try_start_1
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v4, "max-input-size"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    .line 112
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ",maxInputSize="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 114
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 118
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u786c\u89e3\u6210\u529f has_time:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/igrs/medialib/DecodecThread;->h264_has_time:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " size:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v3, :cond_1

    .line 120
    invoke-virtual {v3, v6}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 122
    :cond_1
    iput-boolean v6, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    goto/16 :goto_2

    .line 91
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " startDecoder failed, please check the MediaCodec is init correct"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v3

    .line 124
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u786c\u89e3\u5931\u8d25  e:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    :try_start_3
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mime_type:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "OMX.google.h264.decoder"

    .line 127
    invoke-static {v0}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    goto :goto_1

    :cond_3
    const-string v0, "OMX.google.hevc.decoder"

    .line 129
    invoke-static {v0}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    .line 131
    :goto_1
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_4

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->mSurface:Landroid/view/Surface;

    if-eqz v4, :cond_4

    .line 132
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread;->mMediaFormat:Landroid/media/MediaFormat;

    invoke-virtual {v0, v8, v4, v7, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 133
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 135
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u8f6f\u89e3\u6210\u529f"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_5

    const/4 v4, 0x2

    .line 137
    invoke-virtual {v0, v4}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 139
    :cond_5
    iput-boolean v6, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    .line 141
    :catch_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u8f6f\u89e3\u5931\u8d25  e:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_6

    const/4 v1, -0x1

    .line 143
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 149
    :cond_6
    :goto_2
    :try_start_4
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    if-eqz v0, :cond_7

    .line 150
    invoke-virtual {v0}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->interrupt()V

    .line 151
    iput-object v7, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 156
    :catch_3
    :cond_7
    :try_start_5
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    if-eqz v0, :cond_8

    .line 157
    invoke-virtual {v0}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->interrupt()V

    .line 158
    iput-object v7, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 163
    :catch_4
    :cond_8
    iget-boolean v0, p0, Lcom/igrs/medialib/DecodecThread;->isRunning:Z

    if-eqz v0, :cond_9

    .line 164
    new-instance v0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    invoke-direct {v0, p0, v7}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;-><init>(Lcom/igrs/medialib/DecodecThread;Lcom/igrs/medialib/DecodecThread$1;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeInputThread:Lcom/igrs/medialib/DecodecThread$DecodeInputThread;

    .line 165
    invoke-virtual {v0}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->start()V

    .line 166
    new-instance v0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    invoke-direct {v0, p0, v7}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;-><init>(Lcom/igrs/medialib/DecodecThread;Lcom/igrs/medialib/DecodecThread$1;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread;->mDecodeOutputThread:Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;

    .line 167
    invoke-virtual {v0}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->start()V

    :cond_9
    return-void
.end method
