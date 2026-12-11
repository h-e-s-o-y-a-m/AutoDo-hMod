.class public Lcom/igrs/audio/AndroidBKRecorder;
.super Ljava/lang/Object;
.source "AndroidBKRecorder.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static DEFAULT_AUDIO_SAMPLE_RATE:I = 0xbb80

.field public static DEFAULT_OPUS_CHANNEL:I = 0x2

.field private static instance:Lcom/igrs/audio/AndroidBKRecorder;


# instance fields
.field private audioBuffer:[S

.field private audioRecord:Landroid/media/AudioRecord;

.field private isRecorder:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->isRecorder:Z

    const-string v0, "AndroidBKRecorder->AndroidBKRecorder()"

    .line 27
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/audio/AndroidBKRecorder;
    .locals 2

    .line 17
    sget-object v0, Lcom/igrs/audio/AndroidBKRecorder;->instance:Lcom/igrs/audio/AndroidBKRecorder;

    if-nez v0, :cond_1

    .line 18
    const-class v0, Lcom/igrs/audio/AndroidBKRecorder;

    monitor-enter v0

    .line 19
    :try_start_0
    sget-object v1, Lcom/igrs/audio/AndroidBKRecorder;->instance:Lcom/igrs/audio/AndroidBKRecorder;

    if-nez v1, :cond_0

    .line 20
    new-instance v1, Lcom/igrs/audio/AndroidBKRecorder;

    invoke-direct {v1}, Lcom/igrs/audio/AndroidBKRecorder;-><init>()V

    sput-object v1, Lcom/igrs/audio/AndroidBKRecorder;->instance:Lcom/igrs/audio/AndroidBKRecorder;

    .line 22
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 24
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/audio/AndroidBKRecorder;->instance:Lcom/igrs/audio/AndroidBKRecorder;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->isRecorder:Z

    :try_start_0
    const-string v0, "AndroidBKRecorder->run start "

    .line 55
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 57
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->isRecorder:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_1

    .line 60
    :try_start_1
    iget-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AndroidBKRecorder->run start:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-wide/16 v0, 0x1f4

    .line 62
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 63
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 64
    iget-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AndroidBKRecorder->run stop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x96

    if-ge v0, v1, :cond_0

    .line 70
    iget-boolean v1, p0, Lcom/igrs/audio/AndroidBKRecorder;->isRecorder:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x64

    .line 71
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 77
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AndroidBKRecorder->run-1--e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-wide/16 v0, 0x3e8

    .line 80
    :try_start_3
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_0

    .line 87
    :cond_1
    :try_start_4
    iget-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AndroidBKRecorder->run-2--e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 91
    :goto_2
    const-class v0, Lcom/igrs/audio/AndroidBKRecorder;

    monitor-enter v0

    const/4 v1, 0x0

    .line 92
    :try_start_5
    sput-object v1, Lcom/igrs/audio/AndroidBKRecorder;->instance:Lcom/igrs/audio/AndroidBKRecorder;

    .line 93
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v0, "AndroidBKRecorder->run end "

    .line 94
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    .line 93
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v1
.end method

.method public start(Landroid/media/AudioRecord;)V
    .locals 2

    .line 31
    sget v0, Lcom/igrs/audio/AndroidBKRecorder;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v1, Lcom/igrs/audio/AndroidBKRecorder;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    div-int/lit8 v0, v0, 0x4

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioBuffer:[S

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AndroidBKRecorder->start 1 audioBuffer:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioBuffer:[S

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AndroidBKRecorder->start 1 audioRecord:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 34
    iput-object p1, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    .line 35
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    const-string v0, "AndroidBKRecorder->stop "

    .line 39
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->isRecorder:Z

    .line 41
    iget-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    .line 43
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 44
    iget-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/igrs/audio/AndroidBKRecorder;->audioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
