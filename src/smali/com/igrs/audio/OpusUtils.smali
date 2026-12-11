.class public Lcom/igrs/audio/OpusUtils;
.super Ljava/lang/Object;
.source "OpusUtils.java"


# static fields
.field public static DEFAULT_AUDIO_SAMPLE_RATE:I = 0xbb80

.field public static DEFAULT_OPUS_CHANNEL:I = 0x2

.field private static instance:Lcom/igrs/audio/OpusUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "opusLib"

    .line 17
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 20
    sput-object v0, Lcom/igrs/audio/OpusUtils;->instance:Lcom/igrs/audio/OpusUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpusUtils->new->this:  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public static byteArrayToShortArray([B)[S
    .locals 2

    .line 55
    array-length v0, p0

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [S

    .line 56
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/nio/ShortBuffer;->get([S)Ljava/nio/ShortBuffer;

    return-object v0
.end method

.method public static getInstance()Lcom/igrs/audio/OpusUtils;
    .locals 2

    .line 27
    sget-object v0, Lcom/igrs/audio/OpusUtils;->instance:Lcom/igrs/audio/OpusUtils;

    if-nez v0, :cond_1

    .line 28
    const-class v0, Lcom/igrs/audio/OpusUtils;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Lcom/igrs/audio/OpusUtils;->instance:Lcom/igrs/audio/OpusUtils;

    if-nez v1, :cond_0

    .line 30
    new-instance v1, Lcom/igrs/audio/OpusUtils;

    invoke-direct {v1}, Lcom/igrs/audio/OpusUtils;-><init>()V

    sput-object v1, Lcom/igrs/audio/OpusUtils;->instance:Lcom/igrs/audio/OpusUtils;

    .line 32
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 34
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/audio/OpusUtils;->instance:Lcom/igrs/audio/OpusUtils;

    return-object v0
.end method


# virtual methods
.method public native createDecoder(II)J
.end method

.method public native createEncoder(III)J
.end method

.method public native decode(J[B[S)I
.end method

.method public native decodeFloat(J[B[F)I
.end method

.method public native destroyDecoder(J)V
.end method

.method public native destroyEncoder(J)V
.end method

.method public native encode(J[SI[B)I
.end method

.method public native test()Ljava/lang/String;
.end method

.method public toByteArray([S)[B
    .locals 7

    .line 61
    array-length v0, p1

    shl-int/lit8 v1, v0, 0x1

    .line 62
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    mul-int/lit8 v4, v3, 0x2

    .line 64
    aget-short v5, p1, v3

    shr-int/lit8 v6, v5, 0x8

    int-to-byte v6, v6

    aput-byte v6, v1, v4

    add-int/lit8 v4, v4, 0x1

    shr-int/2addr v5, v2

    int-to-byte v5, v5

    .line 65
    aput-byte v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
