.class public Lcom/igrs/medialib/AndroidBKRecorder;
.super Ljava/lang/Object;
.source "AndroidBKRecorder.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static DEFAULT_AUDIO_SAMPLE_RATE:I = 0xbb80

.field public static DEFAULT_OPUS_CHANNEL:I = 0x2

.field private static instance:Lcom/igrs/medialib/AndroidBKRecorder;


# instance fields
.field private audioBuffer:[S

.field private audioRecord:Landroid/media/AudioRecord;

.field private echoCanceler:Landroid/media/audiofx/AcousticEchoCanceler;

.field private isRecorder:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->isRecorder:Z

    const-string v0, "AndroidBKRecorder->AndroidBKRecorder()"

    .line 30
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/medialib/AndroidBKRecorder;
    .locals 2

    .line 19
    sget-object v0, Lcom/igrs/medialib/AndroidBKRecorder;->instance:Lcom/igrs/medialib/AndroidBKRecorder;

    if-nez v0, :cond_1

    .line 20
    const-class v0, Lcom/igrs/medialib/AndroidBKRecorder;

    monitor-enter v0

    .line 21
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/AndroidBKRecorder;->instance:Lcom/igrs/medialib/AndroidBKRecorder;

    if-nez v1, :cond_0

    .line 22
    new-instance v1, Lcom/igrs/medialib/AndroidBKRecorder;

    invoke-direct {v1}, Lcom/igrs/medialib/AndroidBKRecorder;-><init>()V

    sput-object v1, Lcom/igrs/medialib/AndroidBKRecorder;->instance:Lcom/igrs/medialib/AndroidBKRecorder;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 26
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/AndroidBKRecorder;->instance:Lcom/igrs/medialib/AndroidBKRecorder;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->isRecorder:Z

    const-string v0, "AndroidBKRecorder->run start "

    .line 68
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 69
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->isRecorder:Z

    if-eqz v0, :cond_2

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    if-nez v0, :cond_1

    goto/16 :goto_2

    .line 74
    :cond_1
    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AndroidBKRecorder->run start:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    const-wide/16 v0, 0x1f4

    .line 76
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 77
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 78
    iget-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AndroidBKRecorder->run stop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x96

    if-ge v0, v1, :cond_0

    .line 84
    iget-boolean v1, p0, Lcom/igrs/medialib/AndroidBKRecorder;->isRecorder:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x64

    .line 85
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 91
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AndroidBKRecorder->run-1--e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 94
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 99
    :cond_2
    :goto_2
    const-class v0, Lcom/igrs/medialib/AndroidBKRecorder;

    monitor-enter v0

    const/4 v1, 0x0

    .line 100
    :try_start_2
    sput-object v1, Lcom/igrs/medialib/AndroidBKRecorder;->instance:Lcom/igrs/medialib/AndroidBKRecorder;

    .line 101
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v0, "AndroidBKRecorder->run end "

    .line 102
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    .line 101
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method public start(Landroid/media/AudioRecord;)V
    .locals 2

    .line 36
    sget v0, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v1, Lcom/igrs/medialib/AndroidBKRecorder;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    div-int/lit8 v0, v0, 0x4

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioBuffer:[S

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AndroidBKRecorder->start 1 audioBuffer:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioBuffer:[S

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AndroidBKRecorder->start 1 audioRecord:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    .line 46
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    const-string v0, "AndroidBKRecorder->stop "

    .line 50
    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->isRecorder:Z

    .line 52
    iget-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->echoCanceler:Landroid/media/audiofx/AcousticEchoCanceler;

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0}, Landroid/media/audiofx/AcousticEchoCanceler;->release()V

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_1

    .line 57
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 58
    iget-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/igrs/medialib/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
