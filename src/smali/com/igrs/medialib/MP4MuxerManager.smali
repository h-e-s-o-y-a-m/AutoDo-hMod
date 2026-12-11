.class public Lcom/igrs/medialib/MP4MuxerManager;
.super Ljava/lang/Object;
.source "MP4MuxerManager.java"

# interfaces
.implements Lcom/igrs/audio/OnPcmCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/MP4MuxerManager$VideoThread;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static instance:Lcom/igrs/medialib/MP4MuxerManager;


# instance fields
.field private TAG:Ljava/lang/String;

.field private aacEncoder:Lcom/igrs/mp4/AACEncoder;

.field allCount:I

.field count:I

.field private hasTime:Z

.field private isNeedAudio:Z

.field private isRunning:Z

.field private mp4Muxer:Lcom/igrs/mp4/Mp4Muxer;

.field private needKey:Z

.field private outFilePath:Ljava/lang/String;

.field temp:J

.field private videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private videoThread:Lcom/igrs/medialib/MP4MuxerManager$VideoThread;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "MP4MuxerManager"

    .line 27
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isNeedAudio:Z

    .line 47
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const-wide/16 v1, 0x0

    .line 49
    iput-wide v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->temp:J

    .line 50
    iput v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->count:I

    .line 52
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->needKey:Z

    .line 54
    iput v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->allCount:I

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->hasTime:Z

    .line 56
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isRunning:Z

    .line 44
    invoke-static {}, Lcom/igrs/audio/AudioManage;->getInstance()Lcom/igrs/audio/AudioManage;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/audio/AudioManage;->setOnPcmCallback(Lcom/igrs/audio/OnPcmCallback;)V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/MP4MuxerManager;->mp4Muxer:Lcom/igrs/mp4/Mp4Muxer;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/MP4MuxerManager;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/MP4MuxerManager;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isRunning:Z

    return p0
.end method

.method static synthetic access$400(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method public static getInstance()Lcom/igrs/medialib/MP4MuxerManager;
    .locals 2

    .line 33
    sget-object v0, Lcom/igrs/medialib/MP4MuxerManager;->instance:Lcom/igrs/medialib/MP4MuxerManager;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/igrs/medialib/MP4MuxerManager;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/MP4MuxerManager;->instance:Lcom/igrs/medialib/MP4MuxerManager;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/igrs/medialib/MP4MuxerManager;

    invoke-direct {v1}, Lcom/igrs/medialib/MP4MuxerManager;-><init>()V

    sput-object v1, Lcom/igrs/medialib/MP4MuxerManager;->instance:Lcom/igrs/medialib/MP4MuxerManager;

    .line 38
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/MP4MuxerManager;->instance:Lcom/igrs/medialib/MP4MuxerManager;

    return-object v0
.end method


# virtual methods
.method public onPcm([B)V
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->isNeedAudio:Z

    if-eqz v1, :cond_0

    .line 160
    invoke-virtual {v0, p1}, Lcom/igrs/mp4/AACEncoder;->putPcm([B)V

    :cond_0
    return-void
.end method

.method public putVideoData([B)V
    .locals 5

    .line 127
    iget-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isRunning:Z

    if-nez v0, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/medialib/MP4MuxerManager;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_1

    .line 131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/igrs/medialib/MP4MuxerManager;->temp:J

    .line 132
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fps rev video  fps:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/igrs/medialib/MP4MuxerManager;->count:I

    div-int/lit8 v3, v3, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iput v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->count:I

    .line 135
    :cond_1
    iget v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->count:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->count:I

    .line 136
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v3, 0x1e

    if-le v0, v3, :cond_2

    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    rem-int/lit8 v0, v0, 0x3c

    if-nez v0, :cond_2

    .line 137
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "rev video  map  size="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :cond_2
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v3, 0x258

    if-le v0, v3, :cond_3

    .line 140
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->TAG:Ljava/lang/String;

    const-string v3, "rev video >600 ->clean "

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 142
    iput-boolean v2, p0, Lcom/igrs/medialib/MP4MuxerManager;->needKey:Z

    .line 144
    :cond_3
    iget-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->needKey:Z

    if-eqz v0, :cond_6

    .line 145
    iget-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->hasTime:Z

    if-eqz v0, :cond_4

    const/16 v0, 0x8

    goto :goto_0

    :cond_4
    move v0, v1

    :goto_0
    invoke-static {p1, v0}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    .line 148
    :cond_5
    iput-boolean v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->needKey:Z

    .line 151
    :cond_6
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public startRecord(Ljava/lang/String;Z)V
    .locals 1

    .line 67
    iput-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager;->outFilePath:Ljava/lang/String;

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isRunning:Z

    .line 69
    iput-boolean p2, p0, Lcom/igrs/medialib/MP4MuxerManager;->isNeedAudio:Z

    .line 70
    new-instance v0, Lcom/igrs/mp4/Mp4Muxer;

    invoke-direct {v0, p1, p2}, Lcom/igrs/mp4/Mp4Muxer;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->mp4Muxer:Lcom/igrs/mp4/Mp4Muxer;

    .line 71
    new-instance p1, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;-><init>(Lcom/igrs/medialib/MP4MuxerManager;Lcom/igrs/medialib/MP4MuxerManager$1;)V

    iput-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoThread:Lcom/igrs/medialib/MP4MuxerManager$VideoThread;

    .line 72
    invoke-virtual {p1}, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->start()V

    .line 73
    iget-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    .line 74
    new-instance p1, Lcom/igrs/mp4/AACEncoder;

    invoke-direct {p1}, Lcom/igrs/mp4/AACEncoder;-><init>()V

    iput-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    .line 75
    invoke-virtual {p1}, Lcom/igrs/mp4/AACEncoder;->start()V

    .line 77
    iget-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    new-instance p2, Lcom/igrs/medialib/MP4MuxerManager$1;

    invoke-direct {p2, p0}, Lcom/igrs/medialib/MP4MuxerManager$1;-><init>(Lcom/igrs/medialib/MP4MuxerManager;)V

    invoke-virtual {p1, p2}, Lcom/igrs/mp4/AACEncoder;->setAudioEnCoderListener(Lcom/igrs/mp4/AudioEnCoderListener;)V

    :cond_0
    return-void
.end method

.method public stopRecord()V
    .locals 2

    const-string v0, ""

    .line 103
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->outFilePath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->isRunning:Z

    const/4 v0, 0x0

    .line 106
    :try_start_0
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->mp4Muxer:Lcom/igrs/mp4/Mp4Muxer;

    if-eqz v1, :cond_0

    .line 107
    invoke-virtual {v1}, Lcom/igrs/mp4/Mp4Muxer;->stop()V

    .line 108
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->mp4Muxer:Lcom/igrs/mp4/Mp4Muxer;

    .line 110
    :cond_0
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoThread:Lcom/igrs/medialib/MP4MuxerManager$VideoThread;

    invoke-virtual {v1}, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->interrupt()V

    .line 111
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    if-eqz v1, :cond_1

    .line 112
    invoke-virtual {v1}, Lcom/igrs/mp4/AACEncoder;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    :catch_0
    :cond_1
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->videoThread:Lcom/igrs/medialib/MP4MuxerManager$VideoThread;

    .line 118
    iput-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    return-void
.end method
