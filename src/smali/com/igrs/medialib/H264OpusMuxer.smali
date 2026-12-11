.class public Lcom/igrs/medialib/H264OpusMuxer;
.super Ljava/lang/Object;
.source "H264OpusMuxer.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x200000

.field private static final NAL_IDR:I = 0x5

.field private static final NAL_PPS:I = 0x8

.field private static final NAL_SPS:I = 0x7

.field private static final TAG:Ljava/lang/String; = "H264OpusMuxer"

.field private static audioFormat:Landroid/media/MediaFormat; = null

.field private static audioTrackIndex:I = -0x1

.field private static isNeedAudio:Z = false

.field private static muxer:Landroid/media/MediaMuxer; = null

.field private static videoFormat:Landroid/media/MediaFormat; = null

.field private static videoTrackIndex:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAudioFormat(II)Landroid/media/MediaFormat;
    .locals 1

    const-string v0, "audio/opus"

    .line 88
    invoke-static {v0, p0, p1}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p0

    return-object p0
.end method

.method public static createMuxer(Ljava/lang/String;Z)V
    .locals 1

    .line 30
    sput-boolean p1, Lcom/igrs/medialib/H264OpusMuxer;->isNeedAudio:Z

    .line 32
    :try_start_0
    new-instance p1, Landroid/media/MediaMuxer;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    sput-object p1, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "Muxing failed"

    const-string v0, "H264OpusMuxer"

    .line 34
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    sget-object p0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    if-eqz p0, :cond_0

    .line 37
    :try_start_1
    invoke-virtual {p0}, Landroid/media/MediaMuxer;->stop()V

    .line 38
    sget-object p0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0}, Landroid/media/MediaMuxer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    const-string p1, "Failed to stop muxer"

    .line 40
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private static createVideoFormat([BIII)Landroid/media/MediaFormat;
    .locals 3

    const-string v0, "video/avc"

    .line 66
    invoke-static {v0, p1, p2}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const/4 v1, 0x7

    .line 70
    invoke-static {p0, v1}, Lcom/igrs/medialib/H264OpusMuxer;->findNalUnit([BI)[B

    move-result-object v1

    const/16 v2, 0x8

    .line 71
    invoke-static {p0, v2}, Lcom/igrs/medialib/H264OpusMuxer;->findNalUnit([BI)[B

    move-result-object p0

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    const-string v2, "csd-0"

    .line 73
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    const-string v1, "csd-1"

    .line 74
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    const-string p0, "frame-rate"

    .line 78
    invoke-virtual {v0, p0, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    mul-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x5

    const-string p0, "bitrate"

    .line 79
    invoke-virtual {v0, p0, p1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p0, "i-frame-interval"

    const/4 p1, 0x1

    .line 80
    invoke-virtual {v0, p0, p1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    return-object v0

    .line 76
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "H.264 data does not contain SPS/PPS"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findNalUnit([BI)[B
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 220
    :goto_0
    array-length v2, p0

    add-int/lit8 v2, v2, -0x4

    if-ge v1, v2, :cond_2

    .line 221
    aget-byte v2, p0, v1

    if-nez v2, :cond_1

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p0, v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v1, 0x3

    aget-byte v2, p0, v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v1, 0x4

    .line 222
    aget-byte v3, p0, v2

    and-int/lit8 v3, v3, 0x1f

    if-ne v3, p1, :cond_1

    .line 225
    invoke-static {p0, v2}, Lcom/igrs/medialib/H264OpusMuxer;->findNaluStart([BI)I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 226
    array-length p1, p0

    :cond_0
    sub-int/2addr p1, v2

    .line 228
    new-array v1, p1, [B

    .line 229
    invoke-static {p0, v2, v1, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findNaluStart([BI)I
    .locals 2

    .line 205
    :goto_0
    array-length v0, p0

    add-int/lit8 v0, v0, -0x4

    if-ge p1, v0, :cond_1

    .line 206
    aget-byte v0, p0, p1

    if-nez v0, :cond_0

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    if-nez v0, :cond_0

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    if-nez v0, :cond_0

    add-int/lit8 v0, p1, 0x3

    aget-byte v0, p0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static stopMuxer()V
    .locals 3

    .line 50
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    if-eqz v0, :cond_0

    .line 52
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V

    .line 53
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "H264OpusMuxer"

    const-string v2, "Failed to stop muxer"

    .line 55
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static writeH264Data([B)V
    .locals 13

    .line 101
    sget-boolean v0, Lcom/igrs/medialib/H264OpusMuxer;->isNeedAudio:Z

    const/16 v1, 0x1e

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 102
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->videoFormat:Landroid/media/MediaFormat;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->audioFormat:Landroid/media/MediaFormat;

    if-nez v0, :cond_3

    .line 103
    :cond_0
    invoke-static {p0}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v0

    if-eqz v0, :cond_1

    .line 105
    aget v4, v0, v3

    .line 106
    aget v0, v0, v2

    .line 107
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "w:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",h:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "H264OpusMuxer"

    invoke-static {v6, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-static {p0, v4, v0, v1}, Lcom/igrs/medialib/H264OpusMuxer;->createVideoFormat([BIII)Landroid/media/MediaFormat;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/H264OpusMuxer;->videoFormat:Landroid/media/MediaFormat;

    .line 109
    sget-object v1, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1, v0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    sput v0, Lcom/igrs/medialib/H264OpusMuxer;->videoTrackIndex:I

    :cond_1
    const v0, 0xbb80

    const/4 v1, 0x2

    .line 112
    invoke-static {v0, v1}, Lcom/igrs/medialib/H264OpusMuxer;->createAudioFormat(II)Landroid/media/MediaFormat;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/H264OpusMuxer;->audioFormat:Landroid/media/MediaFormat;

    .line 113
    sget-object v1, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1, v0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    sput v0, Lcom/igrs/medialib/H264OpusMuxer;->audioTrackIndex:I

    .line 115
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V

    goto :goto_0

    .line 118
    :cond_2
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->videoFormat:Landroid/media/MediaFormat;

    if-nez v0, :cond_3

    .line 119
    invoke-static {p0}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v0

    if-eqz v0, :cond_3

    .line 121
    aget v4, v0, v3

    .line 122
    aget v0, v0, v2

    .line 123
    invoke-static {p0, v4, v0, v1}, Lcom/igrs/medialib/H264OpusMuxer;->createVideoFormat([BIII)Landroid/media/MediaFormat;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/H264OpusMuxer;->videoFormat:Landroid/media/MediaFormat;

    .line 124
    sget-object v1, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1, v0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    sput v0, Lcom/igrs/medialib/H264OpusMuxer;->videoTrackIndex:I

    .line 126
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V

    :cond_3
    :goto_0
    const/high16 v0, 0x200000

    .line 130
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 131
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    move v4, v3

    .line 136
    :goto_1
    array-length v5, p0

    if-ge v4, v5, :cond_8

    .line 138
    invoke-static {p0, v4}, Lcom/igrs/medialib/H264OpusMuxer;->findNaluStart([BI)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v6, v4, 0x4

    .line 142
    invoke-static {p0, v6}, Lcom/igrs/medialib/H264OpusMuxer;->findNaluStart([BI)I

    move-result v7

    if-ne v7, v5, :cond_5

    .line 143
    array-length v5, p0

    move v10, v5

    goto :goto_2

    :cond_5
    move v10, v7

    .line 146
    :goto_2
    aget-byte v5, p0, v6

    and-int/lit8 v5, v5, 0x1f

    const/4 v7, 0x7

    if-eq v5, v7, :cond_7

    const/16 v7, 0x8

    if-eq v5, v7, :cond_7

    sub-int v4, v10, v4

    add-int/lit8 v7, v4, -0x4

    .line 152
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 153
    invoke-virtual {v0, p0, v6, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 154
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 v6, 0x0

    .line 156
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    const-wide/16 v11, 0x3e8

    div-long/2addr v8, v11

    const/4 v4, 0x5

    if-ne v5, v4, :cond_6

    move v11, v2

    goto :goto_3

    :cond_6
    move v11, v3

    :goto_3
    move-object v4, v1

    move v5, v6

    move v6, v7

    move-wide v7, v8

    move v9, v11

    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 158
    sget-object v4, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    if-eqz v4, :cond_7

    .line 159
    sget v5, Lcom/igrs/medialib/H264OpusMuxer;->videoTrackIndex:I

    invoke-virtual {v4, v5, v0, v1}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_7
    move v4, v10

    goto :goto_1

    :cond_8
    :goto_4
    return-void
.end method

.method public static writeOpusData([BI)V
    .locals 9

    const/high16 p1, 0x200000

    .line 172
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 173
    new-instance v6, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v6}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/4 v0, 0x0

    move v7, v0

    .line 184
    :goto_0
    array-length v0, p0

    if-ge v7, v0, :cond_1

    .line 185
    array-length v0, p0

    sub-int/2addr v0, v7

    const/16 v1, 0x140

    .line 186
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 188
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 189
    invoke-virtual {p1, p0, v7, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 190
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 v1, 0x0

    .line 192
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long v3, v2, v4

    const/4 v5, 0x0

    move-object v0, v6

    move v2, v8

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 193
    sget-object v0, Lcom/igrs/medialib/H264OpusMuxer;->muxer:Landroid/media/MediaMuxer;

    if-eqz v0, :cond_0

    .line 194
    sget v1, Lcom/igrs/medialib/H264OpusMuxer;->audioTrackIndex:I

    invoke-virtual {v0, v1, p1, v6}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    add-int/2addr v7, v8

    goto :goto_0

    :cond_1
    return-void
.end method
