.class public Lcom/igrs/common/FileThread;
.super Ljava/lang/Thread;
.source "FileThread.java"


# static fields
.field private static FRAME_MAX_LEN:I = 0x4b000


# instance fields
.field private FRAME_MIN_LEN:I

.field private PRE_FRAME_TIME:I

.field private isFinish:Z

.field private path:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/view/Surface;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p2, 0x0

    .line 21
    iput-boolean p2, p0, Lcom/igrs/common/FileThread;->isFinish:Z

    const/16 p2, 0x400

    .line 23
    iput p2, p0, Lcom/igrs/common/FileThread;->FRAME_MIN_LEN:I

    const/16 p2, 0x32

    .line 27
    iput p2, p0, Lcom/igrs/common/FileThread;->PRE_FRAME_TIME:I

    .line 37
    iput-object p1, p0, Lcom/igrs/common/FileThread;->path:Ljava/lang/String;

    return-void
.end method

.method private findHead([BII)I
    .locals 1

    :goto_0
    if-gt p2, p3, :cond_1

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/igrs/common/FileThread;->isHead([BI)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ne p2, p3, :cond_2

    const/4 p2, -0x1

    :cond_2
    return p2
.end method

.method private isHead([BI)Z
    .locals 4

    .line 72
    aget-byte v0, p1, p2

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-nez v0, :cond_0

    add-int/lit8 v0, p2, 0x1

    aget-byte v0, p1, v0

    if-nez v0, :cond_0

    add-int/lit8 v0, p2, 0x2

    aget-byte v0, p1, v0

    if-nez v0, :cond_0

    aget-byte v0, p1, v1

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p2, 0x4

    aget-byte v0, p1, v0

    .line 73
    invoke-direct {p0, v0}, Lcom/igrs/common/FileThread;->isVideoFrameHeadType(B)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 77
    :goto_0
    aget-byte v3, p1, p2

    if-nez v3, :cond_1

    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    if-nez v3, :cond_1

    add-int/lit8 v3, p2, 0x2

    aget-byte v3, p1, v3

    if-ne v3, v2, :cond_1

    add-int/2addr p2, v1

    aget-byte p1, p1, p2

    .line 78
    invoke-direct {p0, p1}, Lcom/igrs/common/FileThread;->isVideoFrameHeadType(B)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    return v2
.end method

.method private isVideoFrameHeadType(B)Z
    .locals 1

    const/16 v0, 0x65

    if-eq p1, v0, :cond_1

    const/16 v0, 0x61

    if-eq p1, v0, :cond_1

    const/16 v0, 0x41

    if-eq p1, v0, :cond_1

    const/16 v0, 0x19

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private onFrame([BII)V
    .locals 0

    return-void
.end method

.method private sleepThread(JJ)V
    .locals 2

    .line 194
    iget v0, p0, Lcom/igrs/common/FileThread;->PRE_FRAME_TIME:I

    int-to-long v0, v0

    sub-long/2addr p3, p1

    sub-long/2addr v0, p3

    const-wide/16 p1, 0x0

    cmp-long p1, v0, p1

    if-lez p1, :cond_0

    .line 197
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 199
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 93
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 94
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/igrs/common/FileThread;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "qf"

    if-eqz v1, :cond_6

    .line 98
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 100
    sget v0, Lcom/igrs/common/FileThread;->FRAME_MAX_LEN:I

    new-array v0, v0, [B

    const/16 v3, 0x2800

    new-array v3, v3, [B

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v6, 0x0

    :cond_0
    move v7, v6

    .line 108
    :goto_0
    iget-boolean v8, p0, Lcom/igrs/common/FileThread;->isFinish:Z

    if-nez v8, :cond_7

    .line 109
    invoke-virtual {v1}, Ljava/io/FileInputStream;->available()I

    move-result v8

    if-lez v8, :cond_5

    .line 110
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    add-int v9, v7, v8

    .line 112
    sget v10, Lcom/igrs/common/FileThread;->FRAME_MAX_LEN:I

    if-ge v9, v10, :cond_0

    .line 114
    invoke-static {v3, v6, v0, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    invoke-direct {p0, v0, v6, v9}, Lcom/igrs/common/FileThread;->findHead([BII)I

    move-result v7

    :goto_1
    if-ltz v7, :cond_4

    .line 119
    invoke-direct {p0, v0, v7}, Lcom/igrs/common/FileThread;->isHead([BI)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 122
    iget v8, p0, Lcom/igrs/common/FileThread;->FRAME_MIN_LEN:I

    add-int/2addr v8, v7

    invoke-direct {p0, v0, v8, v9}, Lcom/igrs/common/FileThread;->findHead([BII)I

    move-result v8

    if-lez v8, :cond_3

    .line 124
    invoke-direct {p0, v0, v8}, Lcom/igrs/common/FileThread;->isHead([BI)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 129
    new-instance v10, Ljava/lang/StringBuffer;

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move v11, v6

    :goto_2
    const/16 v12, 0x1f

    if-ge v11, v12, :cond_1

    .line 131
    aget-byte v12, v0, v11

    invoke-virtual {v10, v12}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v12

    const-string v13, " "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 133
    :cond_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "de->tempByte:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v10}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v10, 0x4

    .line 136
    aget-byte v10, v0, v10

    const/16 v11, 0x19

    if-ne v10, v11, :cond_2

    const-string v7, "headSecondIndex:continue"

    .line 137
    invoke-static {v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_2
    sub-int v10, v8, v7

    .line 140
    invoke-direct {p0, v0, v7, v10}, Lcom/igrs/common/FileThread;->onFrame([BII)V

    .line 144
    :goto_3
    invoke-static {v0, v8, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    .line 145
    array-length v8, v7

    invoke-static {v7, v6, v0, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 147
    array-length v7, v7

    .line 149
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct {p0, v4, v5, v8, v9}, Lcom/igrs/common/FileThread;->sleepThread(JJ)V

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 153
    invoke-direct {p0, v0, v6, v7}, Lcom/igrs/common/FileThread;->findHead([BII)I

    move-result v8

    move v9, v7

    move v7, v8

    goto :goto_1

    :cond_3
    const/4 v7, -0x1

    goto :goto_1

    :cond_4
    move v7, v9

    goto/16 :goto_0

    :cond_5
    const/4 v8, 0x1

    .line 165
    iput-boolean v8, p0, Lcom/igrs/common/FileThread;->isFinish:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 169
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    :cond_6
    const-string v0, "File not found"

    .line 172
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_4
    return-void
.end method

.method public stopThread()V
    .locals 1

    const/4 v0, 0x1

    .line 206
    iput-boolean v0, p0, Lcom/igrs/common/FileThread;->isFinish:Z

    return-void
.end method
