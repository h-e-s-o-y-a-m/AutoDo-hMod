.class public Lcom/igrs/audio/AudioPcmPlayer;
.super Ljava/lang/Thread;
.source "AudioPcmPlayer.java"


# instance fields
.field private data:[B

.field private isStopThread:Z

.field private mAudioFormat:I

.field private mChannel:I

.field private mSampleRate:I

.field private mTrack:Landroid/media/AudioTrack;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/16 v0, 0xc

    .line 12
    iput v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mChannel:I

    const v0, 0xac44

    .line 13
    iput v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mSampleRate:I

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->isStopThread:Z

    const/4 v0, 0x2

    .line 15
    iput v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mAudioFormat:I

    const/16 v0, 0x3c0

    new-array v0, v0, [B

    .line 22
    iput-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->data:[B

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 25
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const-string v0, "AudioPcmPlayer start Thread"

    .line 26
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 28
    :try_start_0
    new-instance v0, Landroid/media/AudioTrack;

    const/4 v2, 0x0

    iget v3, p0, Lcom/igrs/audio/AudioPcmPlayer;->mSampleRate:I

    iget v4, p0, Lcom/igrs/audio/AudioPcmPlayer;->mChannel:I

    iget v5, p0, Lcom/igrs/audio/AudioPcmPlayer;->mAudioFormat:I

    invoke-static {v3, v4, v5}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v6

    const/4 v7, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    iput-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    .line 29
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 30
    iget-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->isStopThread:Z

    if-nez v0, :cond_1

    .line 35
    :try_start_1
    iget-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 36
    iget-object v1, p0, Lcom/igrs/audio/AudioPcmPlayer;->data:[B

    const/4 v2, 0x0

    const/16 v3, 0x3c0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    :cond_1
    const-string v0, "AudioPcmPlayer end Thread"

    .line 42
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public stopPlay()V
    .locals 1

    .line 46
    iget-boolean v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->isStopThread:Z

    if-nez v0, :cond_1

    :try_start_0
    const-string v0, "AudioPcmPlayer stopPlay start"

    .line 48
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->isStopThread:Z

    .line 50
    invoke-virtual {p0}, Lcom/igrs/audio/AudioPcmPlayer;->interrupt()V

    .line 51
    iget-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    .line 53
    iget-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 54
    iget-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lcom/igrs/audio/AudioPcmPlayer;->mTrack:Landroid/media/AudioTrack;

    :cond_0
    const-string v0, "AudioPcmPlayer stopPlay end"

    .line 57
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
