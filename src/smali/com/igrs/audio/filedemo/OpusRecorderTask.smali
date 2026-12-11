.class public Lcom/igrs/audio/filedemo/OpusRecorderTask;
.super Ljava/lang/Object;
.source "OpusRecorderTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private audioBuffer:[B

.field private audioRecord:Landroid/media/AudioRecord;

.field private isRecorder:Z

.field private opusAudioOpusPath:Ljava/lang/String;

.field private opusAudioPcmPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->isRecorder:Z

    .line 28
    iput-object p1, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->opusAudioOpusPath:Ljava/lang/String;

    .line 29
    iput-object p2, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->opusAudioPcmPath:Ljava/lang/String;

    .line 31
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/16 v1, 0x10

    mul-int/2addr v0, v1

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0x64

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioBuffer:[B

    .line 34
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0xc

    :goto_0
    move v5, v1

    .line 36
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v1, 0x2

    invoke-static {v0, v5, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v7

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpusRecorderTask opusAudioOpusPath:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "OpusRecorderTask opusAudioPcmPath:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 39
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "channel:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioBuffer:[B

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 40
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "bufferSize:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 41
    new-instance p1, Landroid/media/AudioRecord;

    const/4 v3, 0x1

    sget v4, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v6, 0x2

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object p1, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioRecord:Landroid/media/AudioRecord;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 21

    move-object/from16 v1, p0

    const-string v2, " pcm_in:"

    const-string v3, "---e:"

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->isRecorder:Z

    .line 52
    :try_start_0
    iget-object v4, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v4}, Landroid/media/AudioRecord;->startRecording()V

    .line 53
    new-instance v4, Ljava/io/File;

    iget-object v5, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->opusAudioOpusPath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance v5, Ljava/io/File;

    iget-object v6, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->opusAudioPcmPath:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 55
    new-instance v6, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_0

    .line 57
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 59
    :cond_0
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 60
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 62
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 63
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 65
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    .line 66
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    .line 67
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 68
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v5, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 70
    new-instance v5, Ljava/io/BufferedOutputStream;

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 71
    new-instance v7, Ljava/io/BufferedOutputStream;

    invoke-direct {v7, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 73
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v14

    .line 74
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v8, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    const/4 v9, 0x3

    invoke-virtual {v14, v0, v8, v9}, Lcom/igrs/audio/OpusUtils;->createEncoder(III)J

    move-result-wide v12

    const/16 v15, 0x3c0

    new-array v11, v15, [S

    .line 77
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->isRecorder:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_5

    .line 80
    :try_start_1
    iget-object v0, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioRecord:Landroid/media/AudioRecord;

    const/4 v9, 0x0

    invoke-virtual {v0, v11, v9, v15}, Landroid/media/AudioRecord;->read([SII)I

    move-result v0

    .line 81
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "pcm read length:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    if-lez v0, :cond_3

    if-gt v0, v15, :cond_3

    const/16 v0, 0xf0

    new-array v10, v0, [B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v16, 0x0

    move-object v8, v14

    move-object/from16 v17, v10

    move-wide v9, v12

    move-object/from16 v18, v11

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-wide v6, v12

    move/from16 v12, v16

    move-object/from16 v13, v17

    .line 85
    :try_start_2
    invoke-virtual/range {v8 .. v13}, Lcom/igrs/audio/OpusUtils;->encode(J[SI[B)I

    move-result v8

    .line 86
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "pcm encodeSize:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " byteArray:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-lez v8, :cond_4

    .line 88
    new-array v0, v8, [B

    move-object/from16 v9, v17

    const/4 v10, 0x0

    .line 89
    invoke-static {v9, v10, v0, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    invoke-virtual {v5, v0}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_3
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v18, v11

    move-wide v6, v12

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v18, v11

    move-wide v6, v12

    .line 96
    :goto_1
    :try_start_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :cond_4
    :goto_2
    move-wide v12, v6

    move-object/from16 v11, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    goto/16 :goto_0

    :cond_5
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-wide v6, v12

    .line 123
    invoke-virtual {v14, v6, v7}, Lcom/igrs/audio/OpusUtils;->destroyEncoder(J)V

    .line 124
    iget-object v0, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 125
    iget-object v0, v1, Lcom/igrs/audio/filedemo/OpusRecorderTask;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    .line 126
    invoke-virtual/range {v20 .. v20}, Ljava/io/BufferedOutputStream;->close()V

    .line 127
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 128
    invoke-virtual {v5}, Ljava/io/BufferedOutputStream;->close()V

    .line 129
    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/igrs/audio/filedemo/OpusRecorderTask;->isRecorder:Z

    return-void
.end method
