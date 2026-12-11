.class public Lcom/igrs/medialib/MediaUtil;
.super Ljava/lang/Object;
.source "MediaUtil.java"


# static fields
.field static c:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BytesToLong([B)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    shl-long/2addr v0, v3

    .line 16
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static LongToBytes(J)[B
    .locals 8

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    add-int/lit8 v3, v2, 0x1

    mul-int/lit8 v4, v3, 0x8

    rsub-int/lit8 v4, v4, 0x40

    shr-long v4, p0, v4

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 26
    aput-byte v4, v1, v2

    move v2, v3

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static checkIsIFrame([B)Z
    .locals 5

    .line 34
    sget v0, Lcom/igrs/medialib/MediaUtil;->c:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/igrs/medialib/MediaUtil;->c:I

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 35
    array-length v2, p0

    const/4 v3, 0x5

    if-ge v2, v3, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v2, 0x4

    .line 40
    aget-byte v2, p0, v2

    .line 41
    aget-byte v4, p0, v0

    if-nez v4, :cond_2

    aget-byte v4, p0, v1

    if-nez v4, :cond_2

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    if-nez v4, :cond_2

    const/4 v4, 0x3

    aget-byte p0, p0, v4

    if-ne p0, v1, :cond_2

    and-int/lit8 p0, v2, 0xf

    const/16 v4, 0x9

    if-eq p0, v4, :cond_1

    const/4 v4, 0x7

    if-eq p0, v4, :cond_1

    const/4 v4, 0x6

    if-eq p0, v4, :cond_1

    if-eq p0, v3, :cond_1

    const/16 p0, 0x41

    if-eq v2, p0, :cond_1

    const/16 p0, 0x27

    if-eq v2, p0, :cond_1

    const/16 p0, 0x40

    if-ne v2, p0, :cond_2

    .line 43
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/igrs/medialib/MediaUtil;->c:I

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " checkTimeIsIFrame--->data:"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 44
    sput v0, Lcom/igrs/medialib/MediaUtil;->c:I

    return v1

    .line 47
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/igrs/medialib/MediaUtil;->c:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " checkTimeIsIFrame-->break->data:"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 48
    sget p0, Lcom/igrs/medialib/MediaUtil;->c:I

    const/16 v1, 0x12c

    if-ne p0, v1, :cond_3

    .line 49
    sput v0, Lcom/igrs/medialib/MediaUtil;->c:I

    :cond_3
    :goto_0
    return v0
.end method

.method public static checkIsIFrame([BI)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 57
    array-length v1, p0

    add-int/lit8 v2, p1, 0x4

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0x9

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-nez v1, :cond_1

    aget-byte v1, p0, v4

    if-nez v1, :cond_1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    aget-byte v1, p0, v3

    if-ne v1, v4, :cond_1

    const/4 v1, 0x4

    aget-byte v1, p0, v1

    if-ne v1, v2, :cond_1

    add-int/lit8 p1, p1, 0x6

    :cond_1
    add-int/lit8 v1, p1, 0x4

    .line 64
    aget-byte v1, p0, v1

    .line 66
    aget-byte v5, p0, p1

    if-nez v5, :cond_2

    add-int/lit8 v5, p1, 0x1

    aget-byte v5, p0, v5

    if-nez v5, :cond_2

    add-int/lit8 v5, p1, 0x2

    aget-byte v5, p0, v5

    if-nez v5, :cond_2

    add-int/2addr p1, v3

    aget-byte p0, p0, p1

    if-ne p0, v4, :cond_2

    and-int/lit8 p0, v1, 0xf

    if-eq p0, v2, :cond_3

    const/4 p1, 0x7

    if-eq p0, p1, :cond_3

    :cond_2
    const/16 p0, 0x40

    if-ne v1, p0, :cond_4

    :cond_3
    return v4

    :cond_4
    and-int/lit8 p0, v1, 0x1f

    const/4 p1, 0x5

    if-ne p0, p1, :cond_5

    move v0, v4

    :cond_5
    :goto_0
    return v0
.end method

.method public static checkIsIFrame1([BI)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 74
    array-length v1, p0

    add-int/lit8 v2, p1, 0x4

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    aget-byte v1, p0, v2

    add-int/lit8 v2, p1, 0x0

    .line 80
    aget-byte v2, p0, v2

    if-nez v2, :cond_2

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    if-nez v2, :cond_2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    if-nez v2, :cond_2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    const/4 p1, 0x1

    if-ne p0, p1, :cond_2

    and-int/lit8 p0, v1, 0xf

    const/16 v1, 0x9

    if-eq p0, v1, :cond_1

    const/4 v1, 0x7

    if-ne p0, v1, :cond_2

    :cond_1
    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public static isDecoderSupport(Ljava/lang/String;)Z
    .locals 7

    .line 104
    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 105
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "isDecoderSupport name="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "MediaUtil"

    invoke-static {v6, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static isEDCoderSupport(Ljava/lang/String;)Z
    .locals 1

    .line 96
    invoke-static {p0}, Lcom/igrs/medialib/MediaUtil;->isEncodeSupport(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/igrs/medialib/MediaUtil;->isDecoderSupport(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEncodeSupport(Ljava/lang/String;)Z
    .locals 7

    .line 114
    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 115
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 116
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "isEncodeSupport name="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "MediaUtil"

    invoke-static {v6, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
