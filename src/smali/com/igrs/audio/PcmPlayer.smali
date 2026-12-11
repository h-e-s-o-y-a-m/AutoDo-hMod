.class public final Lcom/igrs/audio/PcmPlayer;
.super Ljava/lang/Object;
.source "PcmPlayer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000bJ\u0006\u0010\u0013\u001a\u00020\u0011J\u0006\u0010\u0014\u001a\u00020\u0011R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/igrs/audio/PcmPlayer;",
        "",
        "()V",
        "TAG",
        "",
        "audioTrack",
        "Landroid/media/AudioTrack;",
        "bufferSize",
        "",
        "dataSource",
        "Ljava/util/concurrent/LinkedBlockingQueue;",
        "",
        "runnable",
        "Ljava/lang/Runnable;",
        "shouldStop",
        "",
        "putPcmData",
        "",
        "byteArray",
        "start",
        "stop",
        "media_lib_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private audioTrack:Landroid/media/AudioTrack;

.field private bufferSize:I

.field private dataSource:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private runnable:Ljava/lang/Runnable;

.field private shouldStop:Z


# direct methods
.method public static synthetic $r8$lambda$92qKvDi0YNzvQoVs82lc5hlAutE(Lcom/igrs/audio/PcmPlayer;)V
    .locals 0

    invoke-static {p0}, Lcom/igrs/audio/PcmPlayer;->runnable$lambda$1(Lcom/igrs/audio/PcmPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i-DIG0IX52m20cgADEmXyFoUKJ0(Lcom/igrs/audio/PcmPlayer;)V
    .locals 0

    invoke-static {p0}, Lcom/igrs/audio/PcmPlayer;->start$lambda$0(Lcom/igrs/audio/PcmPlayer;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/PcmPlayer;->dataSource:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lcom/igrs/audio/PcmPlayer;->shouldStop:Z

    const-string v0, "WirediOSAudioPlayer"

    .line 17
    iput-object v0, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    .line 48
    new-instance v0, Lcom/igrs/audio/PcmPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/igrs/audio/PcmPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/audio/PcmPlayer;)V

    iput-object v0, p0, Lcom/igrs/audio/PcmPlayer;->runnable:Ljava/lang/Runnable;

    return-void
.end method

.method private static final runnable$lambda$1(Lcom/igrs/audio/PcmPlayer;)V
    .locals 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, -0x13

    .line 51
    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 52
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/audio/PcmPlayer;->shouldStop:Z

    if-nez v0, :cond_1

    .line 53
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->dataSource:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 55
    :try_start_1
    iget-object v1, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v1, :cond_0

    array-length v2, v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 57
    :try_start_2
    iget-object v1, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AudioTrack wirte failed:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :cond_1
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    const-string v1, "audio player will stop"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 62
    :cond_2
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    :cond_3
    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 65
    iget-object p0, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "audio track exception\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static final start$lambda$0(Lcom/igrs/audio/PcmPlayer;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iget-object p0, p0, Lcom/igrs/audio/PcmPlayer;->runnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public final putPcmData([B)V
    .locals 1

    const-string v0, "byteArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->dataSource:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    return-void
.end method

.method public final start()V
    .locals 8

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/igrs/audio/PcmPlayer;->shouldStop:Z

    .line 22
    :try_start_0
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    const-string v1, "try init audioTrack"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 25
    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 26
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    const v2, 0xbb80

    .line 27
    invoke-virtual {v0, v2}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v4

    .line 28
    invoke-static {v2, v1, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v5

    .line 29
    new-instance v0, Landroid/media/AudioTrack;

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    iput-object v0, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 30
    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 31
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 32
    :cond_0
    iget-object v0, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    const-string v1, "audioTrack init success, waiting for play"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 34
    iget-object v1, p0, Lcom/igrs/audio/PcmPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "audioTrack init or play failed:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    .line 38
    new-instance v1, Lcom/igrs/audio/PcmPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/igrs/audio/PcmPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/audio/PcmPlayer;)V

    .line 36
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 38
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stop()V
    .locals 1

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lcom/igrs/audio/PcmPlayer;->shouldStop:Z

    return-void
.end method
