.class public abstract Lcom/igrs/audio/filedemo/DecodeOpusPresenter;
.super Ljava/lang/Object;
.source "DecodeOpusPresenter.java"


# instance fields
.field public BUFFER_LENGTH:I

.field public TAG:Ljava/lang/String;

.field private decodeOpusFilePath:Ljava/lang/String;

.field private isCancel:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "qf"

    .line 14
    iput-object v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->isCancel:Z

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFilePath:Ljava/lang/String;

    const/16 v0, 0x80

    .line 20
    iput v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->BUFFER_LENGTH:I

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/audio/filedemo/DecodeOpusPresenter;Z)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusFileDecoder(Z)V

    return-void
.end method

.method private opusFileDecoder(Z)V
    .locals 10

    .line 62
    iget-object v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFilePath:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusDecodeFinish()V

    return-void

    .line 67
    :cond_0
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v0

    .line 68
    sget v1, Lcom/igrs/audio/OpusUtils;->DEFAULT_AUDIO_SAMPLE_RATE:I

    sget v2, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    invoke-virtual {v0, v1, v2}, Lcom/igrs/audio/OpusUtils;->createDecoder(II)J

    move-result-wide v1

    .line 71
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFilePath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 76
    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-direct {v4, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const-string v5, "DecodeOpusPresenter opusFileDecoder-->"

    .line 77
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 78
    :goto_0
    iget-boolean v5, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->isCancel:Z

    if-nez v5, :cond_4

    .line 79
    iget v5, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->BUFFER_LENGTH:I

    new-array v6, v5, [B

    const/4 v7, 0x0

    .line 82
    :try_start_1
    invoke-virtual {v4, v6, v7, v5}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    const/4 v8, -0x1

    :goto_1
    if-gez v8, :cond_1

    const-string p1, "OpusFileDecoder compare \u5df2\u7ecf\u8bfb\u5b8c\u4e86"

    .line 86
    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_1
    if-eqz p1, :cond_3

    const/16 v8, 0x3c0

    new-array v8, v8, [S

    .line 92
    invoke-static {}, Lcom/igrs/audio/OpusUtils;->getInstance()Lcom/igrs/audio/OpusUtils;

    move-result-object v9

    invoke-virtual {v9, v1, v2, v6, v8}, Lcom/igrs/audio/OpusUtils;->decode(J[B[S)I

    move-result v6

    if-lez v6, :cond_2

    .line 94
    sget v5, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v5, v6

    new-array v5, v5, [S

    .line 95
    sget v9, Lcom/igrs/audio/OpusUtils;->DEFAULT_OPUS_CHANNEL:I

    mul-int/2addr v6, v9

    invoke-static {v8, v7, v5, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 97
    invoke-virtual {p0, v5}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusDecode([S)V

    goto :goto_0

    .line 99
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "opusDecode length :"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " size:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " error:\n"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    packed-switch v6, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v5, "No error"

    .line 102
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    const-string v5, "One or more invalid/out of range arguments"

    .line 105
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_2
    const-string v5, "Not enough bytes allocated in the buffer"

    .line 108
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_3
    const-string v5, "An internal error was detected"

    .line 111
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_4
    const-string v5, "The compressed data passed is corrupted"

    .line 114
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_5
    const-string v5, "Invalid/unsupported request number"

    .line 117
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_6
    const-string v5, "An encoder or decoder structure is invalid or already freed"

    .line 120
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_7
    const-string v5, "Memory allocation has failed"

    .line 123
    invoke-static {v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 128
    :cond_3
    invoke-static {v6}, Lcom/igrs/audio/OpusUtils;->byteArrayToShortArray([B)[S

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusDecode([S)V

    goto/16 :goto_0

    .line 132
    :cond_4
    :goto_2
    invoke-virtual {v0, v1, v2}, Lcom/igrs/audio/OpusUtils;->destroyDecoder(J)V

    .line 134
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    .line 135
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 138
    :catch_1
    invoke-virtual {p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusDecodeFinish()V

    return-void

    .line 73
    :catch_2
    invoke-virtual {p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusDecodeFinish()V

    return-void

    nop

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
.end method


# virtual methods
.method public cancelDecode()V
    .locals 1

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->isCancel:Z

    return-void
.end method

.method public decodeOpusFile(Ljava/lang/String;Z)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DecodeOpusPresenter->decodeOpusFile: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", newThreadRun:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFilePath:Ljava/lang/String;

    const/4 p1, 0x0

    .line 27
    iput-boolean p1, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->isCancel:Z

    if-nez p2, :cond_0

    const/4 p1, 0x1

    .line 29
    invoke-direct {p0, p1}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusFileDecoder(Z)V

    goto :goto_0

    .line 31
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$1;

    invoke-direct {p2, p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$1;-><init>(Lcom/igrs/audio/filedemo/DecodeOpusPresenter;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 37
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_0
    return-void
.end method

.method public abstract opusDecode([S)V
.end method

.method public abstract opusDecodeFinish()V
.end method

.method public readFile(Ljava/lang/String;Z)V
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "readFile: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", newThreadRun:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 43
    iput-object p1, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFilePath:Ljava/lang/String;

    const/4 p1, 0x0

    .line 44
    iput-boolean p1, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->isCancel:Z

    if-nez p2, :cond_0

    .line 46
    invoke-direct {p0, p1}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->opusFileDecoder(Z)V

    goto :goto_0

    .line 48
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$2;

    invoke-direct {p2, p0}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$2;-><init>(Lcom/igrs/audio/filedemo/DecodeOpusPresenter;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 53
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_0
    return-void
.end method
