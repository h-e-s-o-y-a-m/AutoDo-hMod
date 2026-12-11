.class public Lcom/igrs/medialib/H264SPSPaser;
.super Ljava/lang/Object;
.source "H264SPSPaser.java"


# static fields
.field private static final NAL_HEADER:I = 0x4

.field private static nStartBit:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Se([BI)I
    .locals 4

    .line 34
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result p0

    int-to-double v0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    .line 36
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 37
    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_0

    neg-int p1, p1

    :cond_0
    return p1
.end method

.method private static Ue([BI)I
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 13
    :goto_0
    sget v2, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    mul-int/lit8 v3, p1, 0x8

    const/16 v4, 0x80

    if-ge v2, v3, :cond_1

    .line 14
    div-int/lit8 v3, v2, 0x8

    aget-byte v3, p0, v3

    rem-int/lit8 v5, v2, 0x8

    shr-int v5, v4, v5

    and-int/2addr v3, v5

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    .line 18
    sput v2, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x1

    add-int/2addr v2, p1

    .line 20
    sput v2, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    move v2, v0

    :goto_2
    if-ge v0, v1, :cond_3

    shl-int/lit8 v2, v2, 0x1

    .line 25
    sget v3, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    div-int/lit8 v5, v3, 0x8

    aget-byte v5, p0, v5

    rem-int/lit8 v6, v3, 0x8

    shr-int v6, v4, v6

    and-int/2addr v5, v6

    if-eqz v5, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 28
    sput v3, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    shl-int p0, p1, v1

    sub-int/2addr p0, p1

    add-int/2addr p0, v2

    return p0
.end method

.method public static getSizeFromSps([B)[I
    .locals 3

    const/4 v0, 0x0

    .line 182
    :goto_0
    array-length v1, p0

    add-int/lit8 v1, v1, -0x4

    if-ge v0, v1, :cond_2

    .line 183
    aget-byte v1, p0, v0

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p0, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    add-int/lit8 v1, v0, 0x4

    aget-byte v1, p0, v1

    const/16 v2, 0x67

    if-eq v1, v2, :cond_0

    const/16 v2, 0x27

    if-eq v1, v2, :cond_0

    const/16 v2, 0x41

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 186
    array-length v1, p0

    invoke-static {p0, v1, v0}, Lcom/igrs/medialib/H264SPSPaser;->h264_decode_seq_parameter_set([BI[I)Z

    return-object v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSizeFromSps([BI)[I
    .locals 3

    move v0, p1

    .line 195
    :goto_0
    array-length v1, p0

    add-int/lit8 v1, v1, -0x4

    sub-int/2addr v1, p1

    if-ge v0, v1, :cond_2

    .line 196
    aget-byte v1, p0, v0

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p0, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    add-int/lit8 v1, v0, 0x4

    aget-byte v1, p0, v1

    const/16 v2, 0x67

    if-eq v1, v2, :cond_0

    const/16 v2, 0x27

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 199
    array-length v0, p0

    invoke-static {p0, v0, p1}, Lcom/igrs/medialib/H264SPSPaser;->h264_decode_seq_parameter_set([BI[I)Z

    return-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static h264_decode_seq_parameter_set([BI[I)Z
    .locals 6

    const/16 v0, 0x20

    .line 56
    sput v0, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    const/4 v0, 0x1

    .line 57
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    const/4 v1, 0x2

    .line 58
    invoke-static {v1, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    const/4 v1, 0x5

    .line 59
    invoke-static {v1, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    move-result v1

    const/4 v2, 0x7

    const/4 v3, 0x0

    if-ne v1, v2, :cond_5

    const/16 v1, 0x8

    .line 61
    invoke-static {v1, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    move-result v2

    .line 62
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 63
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 64
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 65
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    const/4 v4, 0x4

    .line 66
    invoke-static {v4, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 67
    invoke-static {v1, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 69
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    const/16 v4, 0x64

    if-eq v2, v4, :cond_0

    const/16 v4, 0x6e

    if-eq v2, v4, :cond_0

    const/16 v4, 0x7a

    if-eq v2, v4, :cond_0

    const/16 v4, 0x90

    if-ne v2, v4, :cond_2

    .line 73
    :cond_0
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1

    .line 75
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 77
    :cond_1
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    .line 78
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    .line 79
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 80
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    move-result v2

    new-array v4, v1, [I

    if-eqz v2, :cond_2

    move v2, v3

    :goto_0
    if-ge v2, v1, :cond_2

    .line 85
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    move-result v5

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 89
    :cond_2
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    .line 90
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result v1

    if-nez v1, :cond_3

    .line 92
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    goto :goto_2

    :cond_3
    if-ne v1, v0, :cond_4

    .line 94
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 95
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Se([BI)I

    .line 96
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Se([BI)I

    .line 97
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result v1

    .line 99
    new-array v2, v1, [I

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_4

    .line 101
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Se([BI)I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 104
    :cond_4
    :goto_2
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    .line 105
    invoke-static {v0, p0}, Lcom/igrs/medialib/H264SPSPaser;->u(I[B)I

    .line 106
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result v1

    .line 107
    invoke-static {p0, p1}, Lcom/igrs/medialib/H264SPSPaser;->Ue([BI)I

    move-result p0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x10

    .line 109
    aput v1, p2, v3

    add-int/2addr p0, v0

    mul-int/lit8 p0, p0, 0x10

    .line 110
    aput p0, p2, v0

    return v0

    :cond_5
    return v3
.end method

.method private static u(I[B)I
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v0, p0, :cond_1

    shl-int/lit8 v1, v1, 0x1

    .line 47
    sget v2, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    div-int/lit8 v3, v2, 0x8

    aget-byte v3, p1, v3

    const/16 v4, 0x80

    rem-int/lit8 v5, v2, 0x8

    shr-int/2addr v4, v5

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 50
    sput v2, Lcom/igrs/medialib/H264SPSPaser;->nStartBit:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
