.class public Lcom/igrs/audio/OpusRecorder;
.super Ljava/lang/Object;
.source "OpusRecorder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/audio/OpusRecorder$AudioDataListener;
    }
.end annotation


# static fields
.field private static instance:Lcom/igrs/audio/OpusRecorder;


# instance fields
.field private audioBuffer:[S

.field private audioRecord:Landroid/media/AudioRecord;

.field private dataListener:Lcom/igrs/audio/OpusRecorder$AudioDataListener;

.field private isRecorder:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/igrs/audio/OpusRecorder;->isRecorder:Z

    const-string v0, "OpusRecorder->OpusRecorder()"

    .line 29
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/audio/OpusRecorder;
    .locals 2

    .line 18
    sget-object v0, Lcom/igrs/audio/OpusRecorder;->instance:Lcom/igrs/audio/OpusRecorder;

    if-nez v0, :cond_1

    .line 19
    const-class v0, Lcom/igrs/audio/OpusRecorder;

    monitor-enter v0

    .line 20
    :try_start_0
    sget-object v1, Lcom/igrs/audio/OpusRecorder;->instance:Lcom/igrs/audio/OpusRecorder;

    if-nez v1, :cond_0

    .line 21
    new-instance v1, Lcom/igrs/audio/OpusRecorder;

    invoke-direct {v1}, Lcom/igrs/audio/OpusRecorder;-><init>()V

    sput-object v1, Lcom/igrs/audio/OpusRecorder;->instance:Lcom/igrs/audio/OpusRecorder;

    .line 23
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 25
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/audio/OpusRecorder;->instance:Lcom/igrs/audio/OpusRecorder;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, "OpusRecorder->run---e:"

    const-string v1, "OpusRecorder->run start isRecorder:"

    const/4 v2, 0x1

    .line 65
    iput-boolean v2, p0, Lcom/igrs/audio/OpusRecorder;->isRecorder:Z

    :try_start_0
    const-string v2, "OpusRecorder->run start "

    .line 67
    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 68
    iget-object v2, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v2}, Landroid/media/AudioRecord;->startRecording()V

    .line 69
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v2

    .line 70
    sget v3, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v4, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    const/16 v5, 0x8

    invoke-virtual {v2, v3, v4, v5}, Lcom/igrs/audio/OpusUtils;->createEncoder(III)J

    move-result-wide v9

    .line 81
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/igrs/audio/OpusRecorder;->isRecorder:Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 82
    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/igrs/audio/OpusRecorder;->isRecorder:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_2

    .line 85
    :try_start_1
    iget-object v1, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    iget-object v3, p0, Lcom/igrs/audio/OpusRecorder;->audioBuffer:[S

    array-length v4, v3

    const/4 v11, 0x0

    invoke-virtual {v1, v3, v11, v4}, Landroid/media/AudioRecord;->read([SII)I

    move-result v1

    if-lez v1, :cond_0

    .line 86
    iget-object v6, p0, Lcom/igrs/audio/OpusRecorder;->audioBuffer:[S

    array-length v3, v6

    if-gt v1, v3, :cond_0

    .line 88
    array-length v1, v6

    div-int/lit8 v1, v1, 0x4

    new-array v1, v1, [B

    const/4 v7, 0x0

    move-object v3, v2

    move-wide v4, v9

    move-object v8, v1

    .line 90
    invoke-virtual/range {v3 .. v8}, Lcom/igrs/audio/OpusUtils;->encode(J[SI[B)I

    move-result v3

    if-lez v3, :cond_1

    .line 92
    new-array v4, v3, [B

    .line 93
    invoke-static {v1, v11, v4, v11, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 104
    iget-object v1, p0, Lcom/igrs/audio/OpusRecorder;->dataListener:Lcom/igrs/audio/OpusRecorder$AudioDataListener;

    if-eqz v1, :cond_0

    .line 105
    invoke-interface {v1, v4}, Lcom/igrs/audio/OpusRecorder$AudioDataListener;->onAudioData([B)V

    goto :goto_0

    .line 108
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OpusRecorder pcm encodeSize:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 112
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 113
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 116
    :cond_2
    invoke-virtual {v2, v9, v10}, Lcom/igrs/audio/OpusUtils;->destroyEncoder(J)V

    .line 117
    iget-object v1, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V

    .line 118
    iget-object v1, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_1
    const-string v0, "OpusRecorder->run end "

    .line 122
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public setDataListener(Lcom/igrs/audio/OpusRecorder$AudioDataListener;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/igrs/audio/OpusRecorder;->dataListener:Lcom/igrs/audio/OpusRecorder$AudioDataListener;

    return-void
.end method

.method public start(Landroid/media/AudioRecord;)V
    .locals 2

    .line 37
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v1, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/igrs/audio/OpusRecorder;->audioBuffer:[S

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpusRecorder->start 1 audioBuffer:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/audio/OpusRecorder;->audioBuffer:[S

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpusRecorder->start 1 audioRecord:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    .line 45
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpusRecorder->start 2 audioRecord:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/igrs/audio/OpusRecorder;->isRecorder:Z

    .line 52
    iget-object v0, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    .line 54
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 55
    iget-object v0, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lcom/igrs/audio/OpusRecorder;->audioRecord:Landroid/media/AudioRecord;

    .line 57
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
