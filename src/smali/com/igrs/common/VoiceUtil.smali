.class public Lcom/igrs/common/VoiceUtil;
.super Ljava/lang/Object;
.source "VoiceUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addADTStoPacket([BI)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 90
    aput-byte v1, p0, v0

    const/4 v0, 0x1

    const/4 v1, -0x7

    .line 91
    aput-byte v1, p0, v0

    const/16 v0, 0x50

    int-to-byte v0, v0

    const/4 v1, 0x2

    .line 92
    aput-byte v0, p0, v1

    shr-int/lit8 v0, p1, 0xb

    const/16 v1, 0x80

    add-int/2addr v1, v0

    int-to-byte v0, v1

    const/4 v1, 0x3

    .line 93
    aput-byte v0, p0, v1

    and-int/lit16 v0, p1, 0x7ff

    shr-int/2addr v0, v1

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 94
    aput-byte v0, p0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v0, 0x5

    shl-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1f

    int-to-byte p1, p1

    .line 95
    aput-byte p1, p0, v0

    const/4 p1, 0x6

    const/4 v0, -0x4

    .line 96
    aput-byte v0, p0, p1

    return-void
.end method

.method public static addADTStoPacket_16([BI)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 69
    aput-byte v1, p0, v0

    const/4 v0, 0x1

    const/4 v1, -0x7

    .line 70
    aput-byte v1, p0, v0

    const/16 v0, 0x60

    int-to-byte v0, v0

    const/4 v1, 0x2

    .line 71
    aput-byte v0, p0, v1

    shr-int/lit8 v0, p1, 0xb

    const/16 v1, 0x80

    add-int/2addr v1, v0

    int-to-byte v0, v1

    const/4 v1, 0x3

    .line 72
    aput-byte v0, p0, v1

    and-int/lit16 v0, p1, 0x7ff

    shr-int/2addr v0, v1

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 73
    aput-byte v0, p0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v0, 0x5

    shl-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1f

    int-to-byte p1, p1

    .line 74
    aput-byte p1, p0, v0

    const/4 p1, 0x6

    const/4 v0, -0x4

    .line 75
    aput-byte v0, p0, p1

    return-void
.end method

.method public static getCSD0(III)[B
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 198
    fill-array-data v1, :array_0

    const/16 v2, 0x10

    new-array v3, v2, [B

    .line 199
    fill-array-data v3, :array_1

    new-array v4, v2, [B

    .line 200
    fill-array-data v4, :array_2

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v0, :cond_1

    .line 202
    aget-byte v7, v1, v6

    and-int/lit16 v7, v7, 0xff

    if-ne v7, p0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_1
    move p0, v5

    :goto_2
    if-ge p0, v2, :cond_3

    .line 208
    aget-byte v0, v3, p0

    and-int/lit16 v0, v0, 0xff

    if-ne v0, p1, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_3
    move p0, v5

    :goto_3
    move p1, v5

    :goto_4
    if-ge p1, v2, :cond_5

    .line 214
    aget-byte v0, v4, p1

    and-int/lit16 v0, v0, 0xff

    if-ne v0, p2, :cond_4

    goto :goto_5

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_5
    move p1, v5

    :goto_5
    const/4 p2, 0x2

    new-array p2, p2, [B

    const/4 v0, 0x1

    add-int/2addr v6, v0

    shl-int/lit8 v1, v6, 0x3

    shr-int/lit8 v2, p0, 0x1

    or-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p2, v5

    shl-int/lit8 p0, p0, 0x7

    and-int/lit16 p0, p0, 0x80

    int-to-byte p0, p0

    shl-int/lit8 p1, p1, 0x3

    or-int/2addr p0, p1

    int-to-byte p0, p0

    aput-byte p0, p2, v0

    return-object p2

    :array_0
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
    .end array-data

    :array_2
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
    .end array-data
.end method

.method public static increasePCM([BI)[B
    .locals 6

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 40
    :cond_0
    array-length v1, p0

    shr-int/lit8 v0, v1, 0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    mul-int/lit8 v2, v1, 0x2

    .line 42
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    int-to-short v3, v3

    mul-int/2addr v3, p1

    const/16 v5, 0x7fff

    .line 44
    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v5, -0x8000

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-byte v5, v3

    .line 45
    aput-byte v5, p0, v2

    shr-int/lit8 v2, v3, 0x8

    int-to-byte v2, v2

    .line 46
    aput-byte v2, p0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public static noise([BI)[B
    .locals 6

    .line 18
    new-array v0, p1, [B

    shr-int/lit8 p1, p1, 0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    mul-int/lit8 v2, v1, 0x2

    .line 21
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    int-to-short v3, v3

    shr-int/lit8 v3, v3, 0x2

    int-to-short v3, v3

    int-to-byte v5, v3

    .line 22
    aput-byte v5, v0, v2

    shr-int/lit8 v2, v3, 0x8

    int-to-byte v2, v2

    .line 23
    aput-byte v2, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
