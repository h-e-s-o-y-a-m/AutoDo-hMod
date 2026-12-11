.class public Lcom/igrs/audio/filedemo/OpusPlayTask;
.super Lcom/igrs/audio/filedemo/DecodeOpusPresenter;
.source "OpusPlayTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/audio/filedemo/OpusPlayTask$OnOpusPlayListener;
    }
.end annotation


# instance fields
.field audioManager:Landroid/media/AudioManager;

.field private audioTrack:Landroid/media/AudioTrack;

.field private filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;

.field private filePcmOutputStream:Ljava/io/FileOutputStream;

.field private isPCM:Z

.field isPlay:Z

.field public onOpusPlayListener:Lcom/igrs/audio/filedemo/OpusPlayTask$OnOpusPlayListener;

.field private recorderDecodedPcmFilePath:Ljava/lang/String;

.field private recorderFilePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/media/AudioManager;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 9

    .line 31
    invoke-direct {p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->onOpusPlayListener:Lcom/igrs/audio/filedemo/OpusPlayTask$OnOpusPlayListener;

    const/4 v1, 0x0

    .line 21
    iput-boolean v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPlay:Z

    .line 22
    iput-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmOutputStream:Ljava/io/FileOutputStream;

    .line 23
    iput-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;

    .line 32
    iput-object p1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioManager:Landroid/media/AudioManager;

    .line 33
    iput-object p2, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->recorderFilePath:Ljava/lang/String;

    .line 34
    iput-object p3, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->recorderDecodedPcmFilePath:Ljava/lang/String;

    .line 35
    iput-boolean p4, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPCM:Z

    .line 37
    sget p2, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const/4 p2, 0x4

    goto :goto_0

    :cond_0
    const/16 p2, 0xc

    .line 39
    :goto_0
    sget v1, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v2, 0x2

    invoke-static {v1, p2, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v6

    .line 41
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v4

    .line 42
    new-instance v1, Landroid/media/AudioFormat$Builder;

    invoke-direct {v1}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 43
    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    .line 44
    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 45
    invoke-virtual {v1, p2}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 46
    invoke-virtual {v1}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v5

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OpusPlayTask channel:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " bufferSize:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p1}, Landroid/media/AudioManager;->generateAudioSessionId()I

    move-result v8

    .line 51
    new-instance p1, Landroid/media/AudioTrack;

    const/4 v7, 0x1

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    iput-object p1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioTrack:Landroid/media/AudioTrack;

    .line 52
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    if-nez p4, :cond_3

    .line 53
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_1

    .line 56
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 58
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 59
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 62
    :cond_2
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    .line 63
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object p2, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmOutputStream:Ljava/io/FileOutputStream;

    .line 64
    new-instance p1, Ljava/io/BufferedOutputStream;

    iget-object p2, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmOutputStream:Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method


# virtual methods
.method public opusDecode([S)V
    .locals 3

    .line 99
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioTrack:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Landroid/media/AudioTrack;->write([SII)I

    .line 100
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;

    if-eqz v0, :cond_0

    .line 102
    :try_start_0
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/igrs/audio/OpusUtils;->toByteArray([S)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 104
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public opusDecodeFinish()V
    .locals 0

    return-void
.end method

.method public run()V
    .locals 3

    const-string v0, "OpusPlayTask ->run->isPCM:"

    .line 117
    :try_start_0
    iget-object v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->play()V

    const/4 v1, 0x1

    .line 118
    iput-boolean v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPlay:Z

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPCM:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " recorderFilePath:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->recorderFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 120
    iget-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPCM:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->recorderFilePath:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/audio/filedemo/OpusPlayTask;->decodeOpusFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->recorderFilePath:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/audio/filedemo/OpusPlayTask;->readFile(Ljava/lang/String;Z)V

    .line 125
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPlay:Z

    if-eqz v0, :cond_1

    .line 126
    invoke-virtual {p0}, Lcom/igrs/audio/filedemo/OpusPlayTask;->stop()V

    .line 127
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->onOpusPlayListener:Lcom/igrs/audio/filedemo/OpusPlayTask$OnOpusPlayListener;

    if-eqz v0, :cond_1

    .line 128
    invoke-interface {v0}, Lcom/igrs/audio/filedemo/OpusPlayTask$OnOpusPlayListener;->onCompere()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 132
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OpusPlayTask ->run e :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public stop()V
    .locals 2

    .line 72
    iget-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPlay:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->isPlay:Z

    .line 74
    invoke-virtual {p0}, Lcom/igrs/audio/filedemo/OpusPlayTask;->cancelDecode()V

    .line 75
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 76
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    .line 77
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 79
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    :catch_0
    iput-object v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmBufferedOutputStream:Ljava/io/BufferedOutputStream;

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmOutputStream:Ljava/io/FileOutputStream;

    if-eqz v0, :cond_1

    .line 87
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 91
    :catch_1
    iput-object v1, p0, Lcom/igrs/audio/filedemo/OpusPlayTask;->filePcmOutputStream:Ljava/io/FileOutputStream;

    :cond_1
    return-void
.end method
