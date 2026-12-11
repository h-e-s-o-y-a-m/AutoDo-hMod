.class public Lcom/igrs/mp4/Mp4Muxer;
.super Ljava/lang/Object;
.source "Mp4Muxer.java"


# instance fields
.field private TAG:Ljava/lang/String;

.field private aFormat:Landroid/media/MediaFormat;

.field count:I

.field private isOut:Z

.field last_a:J

.field last_v:J

.field private mAudioTrackIndex:I

.field private mMuxer:Landroid/media/MediaMuxer;

.field private mVideoTrackIndex:I

.field private mastAudio:Z

.field private startPts:J

.field private startRecord:Z

.field private vFormat:Landroid/media/MediaFormat;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Mp4Muxer"

    .line 18
    iput-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mVideoTrackIndex:I

    iput v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mAudioTrackIndex:I

    const-wide/16 v0, 0x0

    .line 23
    iput-wide v0, p0, Lcom/igrs/mp4/Mp4Muxer;->startPts:J

    const/4 v2, 0x0

    .line 27
    iput-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->isOut:Z

    .line 78
    iput v2, p0, Lcom/igrs/mp4/Mp4Muxer;->count:I

    .line 171
    iput-wide v0, p0, Lcom/igrs/mp4/Mp4Muxer;->last_a:J

    .line 172
    iput-wide v0, p0, Lcom/igrs/mp4/Mp4Muxer;->last_v:J

    .line 31
    :try_start_0
    iput-boolean p2, p0, Lcom/igrs/mp4/Mp4Muxer;->mastAudio:Z

    .line 32
    new-instance p2, Landroid/media/MediaMuxer;

    invoke-direct {p2, p1, v2}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 34
    iget-object p2, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mp4Muxer -- init error:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private declared-synchronized startMuxer()V
    .locals 4

    const-string v0, "Mp4Muxer -- mastAudio:"

    const-string v1, "Mp4Muxer --  mastAudio:"

    monitor-enter p0

    .line 45
    :try_start_0
    iget-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 46
    monitor-exit p0

    return-void

    .line 48
    :cond_0
    :try_start_1
    iget-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mastAudio:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 49
    iget-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    if-eqz v1, :cond_3

    .line 50
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mVideoTrackIndex:I

    .line 51
    iget-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->aFormat:Landroid/media/MediaFormat;

    if-eqz v1, :cond_1

    .line 52
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mAudioTrackIndex:I

    .line 54
    :cond_1
    iget-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1}, Landroid/media/MediaMuxer;->start()V

    .line 55
    iput-boolean v3, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    .line 56
    iget-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mastAudio:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  start--------end"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 59
    :cond_2
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    if-eqz v0, :cond_3

    .line 60
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    iput v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mVideoTrackIndex:I

    .line 61
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V

    .line 62
    iput-boolean v3, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    .line 63
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mastAudio:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " start--------end"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/mp4/Mp4Muxer;->startPts:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public addAudioTrack(Landroid/media/MediaFormat;)V
    .locals 1

    .line 70
    iput-object p1, p0, Lcom/igrs/mp4/Mp4Muxer;->aFormat:Landroid/media/MediaFormat;

    .line 71
    iget-boolean v0, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    iput p1, p0, Lcom/igrs/mp4/Mp4Muxer;->mAudioTrackIndex:I

    goto :goto_0

    .line 74
    :cond_0
    invoke-direct {p0}, Lcom/igrs/mp4/Mp4Muxer;->startMuxer()V

    :goto_0
    return-void
.end method

.method public declared-synchronized stop()V
    .locals 5

    const-string v0, "MpxMuxer stop..release..e:"

    const-string v1, "MpxMuxer stop..stop..e:"

    monitor-enter p0

    .line 216
    :try_start_0
    iget-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->isOut:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 217
    iput-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->isOut:Z

    .line 218
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    const-string v3, "MpxMuxer stop...."

    invoke-static {v2, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 221
    :try_start_1
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 223
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 224
    iget-object v3, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 227
    :goto_0
    :try_start_3
    iget-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V

    const/4 v1, 0x0

    .line 228
    iput-object v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v1

    .line 230
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 231
    iget-object v2, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 236
    :cond_0
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized writeAudioData(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 4

    monitor-enter p0

    .line 177
    :try_start_0
    iget-boolean v0, p0, Lcom/igrs/mp4/Mp4Muxer;->isOut:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 178
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mAudioTrackIndex:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 180
    monitor-exit p0

    return-void

    .line 184
    :cond_1
    :try_start_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/mp4/Mp4Muxer;->startPts:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iput-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 185
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    iget v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mAudioTrackIndex:I

    invoke-virtual {v0, v1, p1, p2}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 187
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 211
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized writeVideoData([BII)V
    .locals 7

    const-string v0, "writeVideoData buffer:"

    monitor-enter p0

    .line 81
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/mp4/Mp4Muxer;->isOut:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit p0

    return-void

    .line 82
    :cond_0
    :try_start_1
    iget v1, p0, Lcom/igrs/mp4/Mp4Muxer;->count:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/igrs/mp4/Mp4Muxer;->count:I

    .line 84
    iget v1, p0, Lcom/igrs/mp4/Mp4Muxer;->mVideoTrackIndex:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v1, v3, :cond_1

    .line 85
    array-length p2, p1

    .line 86
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 87
    invoke-virtual {p3, p1, v4, p2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 88
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 89
    iput v4, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 90
    iput p2, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 91
    iput v2, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 93
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/igrs/mp4/Mp4Muxer;->startPts:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iput-wide v2, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 95
    iget-object p2, p0, Lcom/igrs/mp4/Mp4Muxer;->mMuxer:Landroid/media/MediaMuxer;

    iget v2, p0, Lcom/igrs/mp4/Mp4Muxer;->mVideoTrackIndex:I

    invoke-virtual {p2, v2, p3, v1}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 96
    iget-object p2, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ",startRecord:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p3, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_1
    const/4 v0, 0x4

    .line 98
    aget-byte v0, p1, v0

    and-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x7

    if-ne v0, v1, :cond_4

    .line 101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move v1, v4

    move v3, v1

    .line 103
    :goto_0
    array-length v5, p1

    add-int/lit8 v5, v5, -0x3

    if-ge v1, v5, :cond_3

    .line 104
    aget-byte v5, p1, v1

    if-nez v5, :cond_2

    add-int/lit8 v5, v1, 0x1

    aget-byte v5, p1, v5

    if-nez v5, :cond_2

    add-int/lit8 v5, v1, 0x2

    aget-byte v5, p1, v5

    if-nez v5, :cond_2

    add-int/lit8 v5, v1, 0x3

    aget-byte v5, p1, v5

    if-ne v5, v2, :cond_2

    .line 105
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 109
    :cond_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v1, v3

    .line 110
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 112
    new-array v5, v1, [B

    .line 113
    invoke-static {p1, v3, v5, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x2

    .line 114
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v1, v3

    .line 115
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 116
    new-array v2, v1, [B

    .line 117
    invoke-static {p1, v0, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v0, "video/avc"

    .line 149
    invoke-static {v0, p2, p3}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "csd-0"

    .line 151
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 152
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "csd-1"

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 154
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "color-format"

    const/16 v2, 0x13

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 155
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "max-input-size"

    mul-int v2, p2, p3

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 156
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "frame-rate"

    const/16 v2, 0x1e

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 157
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->vFormat:Landroid/media/MediaFormat;

    const-string v1, "capture-rate"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 158
    invoke-direct {p0}, Lcom/igrs/mp4/Mp4Muxer;->startMuxer()V

    .line 159
    iget-object v0, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buffer:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",startRecord:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-boolean v0, p0, Lcom/igrs/mp4/Mp4Muxer;->startRecord:Z

    if-eqz v0, :cond_4

    .line 161
    invoke-virtual {p0, p1, p2, p3}, Lcom/igrs/mp4/Mp4Muxer;->writeVideoData([BII)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 164
    :try_start_3
    iget-object p2, p0, Lcom/igrs/mp4/Mp4Muxer;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "w h264 e:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 169
    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
