.class public Lcom/igrs/audio/OpusPlayer;
.super Ljava/lang/Object;
.source "OpusPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static TAG:Ljava/lang/String; = "OpusPlayer"


# instance fields
.field private audioManager:Landroid/media/AudioManager;

.field private audioTrack:Landroid/media/AudioTrack;

.field private decoderHandler:J

.field private decoderType:I

.field isExit:Z

.field private mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

.field private sessionId:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/media/AudioManager;)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const-wide/16 v0, 0x0

    .line 20
    iput-wide v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderType:I

    .line 24
    iput-object p1, p0, Lcom/igrs/audio/OpusPlayer;->audioManager:Landroid/media/AudioManager;

    return-void
.end method

.method public constructor <init>(Landroid/media/AudioManager;Lcom/igrs/audio/OnPcmCallback;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const-wide/16 v0, 0x0

    .line 20
    iput-wide v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderType:I

    .line 28
    iput-object p1, p0, Lcom/igrs/audio/OpusPlayer;->audioManager:Landroid/media/AudioManager;

    .line 29
    iput-object p2, p0, Lcom/igrs/audio/OpusPlayer;->onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

    return-void
.end method


# virtual methods
.method public putData([B)V
    .locals 5

    const-string v0, " putData ->mOpusDataQueue:"

    .line 71
    :try_start_0
    iget-object v1, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 75
    :goto_0
    iget-object p1, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p1

    const/16 v1, 0x1e

    if-le p1, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0xbb8

    rem-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    .line 76
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 77
    iget-object p1, p0, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 93
    :try_start_0
    iget-object v0, v1, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 94
    :cond_0
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/audio/OpusPlayer;->isExit:Z

    if-nez v0, :cond_4

    .line 95
    iget-object v0, v1, Lcom/igrs/audio/OpusPlayer;->mOpusDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 98
    iget v2, v1, Lcom/igrs/audio/OpusPlayer;->decoderType:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "No error"

    const-string v4, "One or more invalid/out of range arguments"

    const-string v5, "Not enough bytes allocated in the buffer"

    const-string v6, "An internal error was detected"

    const-string v7, "The compressed data passed is corrupted"

    const-string v8, "Invalid/unsupported request number"

    const-string v9, "An encoder or decoder structure is invalid or already freed"

    const-string v10, "Memory allocation has failed"

    const-string v11, " error:\n"

    const-string v12, " size:"

    const-string v13, "opusDecode length :"

    const/16 v14, 0xf00

    const/4 v15, 0x0

    if-nez v2, :cond_2

    :try_start_1
    new-array v2, v14, [S

    .line 100
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v14

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    iget-wide v9, v1, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    invoke-virtual {v14, v9, v10, v0, v2}, Lcom/igrs/audio/OpusUtils;->decode(J[B[S)I

    move-result v9

    if-lez v9, :cond_1

    .line 103
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v0, v9

    new-array v3, v0, [S

    .line 104
    sget v4, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v9, v4

    invoke-static {v2, v15, v3, v15, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    iget-object v2, v1, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v2, v3, v15, v0}, Landroid/media/AudioTrack;->write([SII)I

    .line 106
    iget-object v0, v1, Lcom/igrs/audio/OpusPlayer;->onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

    if-eqz v0, :cond_0

    .line 107
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/igrs/audio/OpusUtils;->toByteArray([S)[B

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/igrs/audio/OnPcmCallback;->onPcm([B)V

    goto :goto_0

    .line 110
    :cond_1
    sget-object v2, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    array-length v0, v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch v9, :pswitch_data_0

    goto/16 :goto_0

    .line 113
    :pswitch_0
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 116
    :pswitch_1
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 119
    :pswitch_2
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 122
    :pswitch_3
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 125
    :pswitch_4
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v7}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 128
    :pswitch_5
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v8}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 131
    :pswitch_6
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    move-object/from16 v9, v16

    invoke-static {v0, v9}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 134
    :pswitch_7
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    move-object/from16 v10, v17

    invoke-static {v0, v10}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    const/4 v15, 0x1

    if-ne v2, v15, :cond_0

    new-array v2, v14, [F

    .line 141
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v14

    move-object v15, v9

    move-object/from16 v17, v10

    iget-wide v9, v1, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    invoke-virtual {v14, v9, v10, v0, v2}, Lcom/igrs/audio/OpusUtils;->decodeFloat(J[B[F)I

    move-result v9

    if-lez v9, :cond_3

    mul-int/lit8 v9, v9, 0x1

    .line 144
    new-array v0, v9, [F

    const/4 v3, 0x0

    .line 145
    invoke-static {v2, v3, v0, v3, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 147
    iget-object v2, v1, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v2, v0, v3, v9, v3}, Landroid/media/AudioTrack;->write([FIII)I

    goto/16 :goto_0

    .line 149
    :cond_3
    sget-object v2, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    array-length v0, v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch v9, :pswitch_data_1

    goto/16 :goto_0

    .line 152
    :pswitch_8
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 155
    :pswitch_9
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 158
    :pswitch_a
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 161
    :pswitch_b
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 164
    :pswitch_c
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v7}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 167
    :pswitch_d
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v8}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 170
    :pswitch_e
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    move-object v2, v15

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 173
    :pswitch_f
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    move-object/from16 v2, v17

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 180
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 181
    sget-object v2, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "OpusPlayTask ->run e :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/audio/OpusPlayer;->stop()V

    return-void

    :pswitch_data_0
    .packed-switch -0x7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x7
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method public start()V
    .locals 9

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderType:I

    .line 35
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/16 v0, 0xc

    .line 37
    :goto_0
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v1

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v3, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    invoke-virtual {v1, v2, v3}, Lcom/igrs/audio/OpusUtils;->createDecoder(II)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    .line 39
    sget v1, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v2, 0x2

    invoke-static {v1, v0, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v6

    .line 40
    sget-object v1, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "start bufferSize="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",decoderHandler="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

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
    invoke-virtual {v1, v0}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v5

    .line 47
    iget-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->generateAudioSessionId()I

    move-result v0

    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->sessionId:I

    .line 48
    new-instance v0, Landroid/media/AudioTrack;

    const/4 v7, 0x1

    iget v8, p0, Lcom/igrs/audio/OpusPlayer;->sessionId:I

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    iput-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    .line 49
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public start32()V
    .locals 8

    const/4 v0, 0x1

    .line 53
    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderType:I

    .line 55
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v1

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    invoke-virtual {v1, v2, v0}, Lcom/igrs/audio/OpusUtils;->createDecoder(II)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    .line 56
    sget v0, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    const/4 v1, 0x4

    invoke-static {v0, v1, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v5

    .line 57
    sget-object v0, Lcom/igrs/audio/OpusPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "start32 bufferSize="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",decoderHandler="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/igrs/audio/OpusPlayer;->decoderHandler:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 59
    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 60
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    .line 61
    invoke-virtual {v0, v2}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 62
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v4

    .line 64
    iget-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->generateAudioSessionId()I

    move-result v0

    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->sessionId:I

    .line 65
    new-instance v0, Landroid/media/AudioTrack;

    const/4 v6, 0x1

    iget v7, p0, Lcom/igrs/audio/OpusPlayer;->sessionId:I

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    iput-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    .line 66
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 82
    iget-boolean v0, p0, Lcom/igrs/audio/OpusPlayer;->isExit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/igrs/audio/OpusPlayer;->isExit:Z

    const/4 v0, 0x0

    .line 84
    iput v0, p0, Lcom/igrs/audio/OpusPlayer;->decoderType:I

    .line 85
    iget-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 86
    iget-object v0, p0, Lcom/igrs/audio/OpusPlayer;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    :cond_0
    return-void
.end method
