.class public Lcom/igrs/medialib/VideoManage;
.super Ljava/lang/Object;
.source "VideoManage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;
    }
.end annotation


# static fields
.field private static volatile instance:Lcom/igrs/medialib/VideoManage;


# instance fields
.field private TAG:Ljava/lang/String;

.field allCount:I

.field count:I

.field public csd0:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public csd1:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private hasTime:Z

.field private isExit:Z

.field public isH264:Z

.field private needKey:Z

.field public phoneSize:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field temp:J

.field public useOpus:Z

.field private videoPlayCallBack:Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;

.field public videoQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/igrs/medialib/entity/FramePacket;",
            ">;"
        }
    .end annotation
.end field

.field public videoSize:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public viewSize:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "VideoManage"

    .line 12
    iput-object v0, p0, Lcom/igrs/medialib/VideoManage;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/igrs/medialib/VideoManage;->isExit:Z

    .line 16
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v2, 0x320

    invoke-direct {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v1, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 18
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v1, p0, Lcom/igrs/medialib/VideoManage;->videoQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 24
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/igrs/medialib/VideoManage;->videoSize:Landroid/util/Pair;

    .line 26
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/igrs/medialib/VideoManage;->viewSize:Landroid/util/Pair;

    .line 28
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/igrs/medialib/VideoManage;->phoneSize:Landroid/util/Pair;

    const/4 v1, 0x1

    .line 35
    iput-boolean v1, p0, Lcom/igrs/medialib/VideoManage;->hasTime:Z

    const-wide/16 v1, 0x0

    .line 76
    iput-wide v1, p0, Lcom/igrs/medialib/VideoManage;->temp:J

    .line 77
    iput v0, p0, Lcom/igrs/medialib/VideoManage;->count:I

    .line 79
    iput-boolean v0, p0, Lcom/igrs/medialib/VideoManage;->needKey:Z

    .line 81
    iput v0, p0, Lcom/igrs/medialib/VideoManage;->allCount:I

    return-void
.end method

.method public static getInstance()Lcom/igrs/medialib/VideoManage;
    .locals 2

    .line 53
    sget-object v0, Lcom/igrs/medialib/VideoManage;->instance:Lcom/igrs/medialib/VideoManage;

    if-nez v0, :cond_1

    .line 54
    const-class v0, Lcom/igrs/medialib/VideoManage;

    monitor-enter v0

    .line 55
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/VideoManage;->instance:Lcom/igrs/medialib/VideoManage;

    if-nez v1, :cond_0

    .line 56
    new-instance v1, Lcom/igrs/medialib/VideoManage;

    invoke-direct {v1}, Lcom/igrs/medialib/VideoManage;-><init>()V

    sput-object v1, Lcom/igrs/medialib/VideoManage;->instance:Lcom/igrs/medialib/VideoManage;

    .line 58
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 60
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/VideoManage;->instance:Lcom/igrs/medialib/VideoManage;

    return-object v0
.end method


# virtual methods
.method public getVideoPlayCallBack()Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->videoPlayCallBack:Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/igrs/medialib/VideoManage;->isExit:Z

    .line 67
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 68
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->videoQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lcom/igrs/medialib/VideoManage;->allCount:I

    .line 71
    const-class v0, Lcom/igrs/medialib/VideoManage;

    monitor-enter v0

    const/4 v1, 0x0

    .line 72
    :try_start_0
    sput-object v1, Lcom/igrs/medialib/VideoManage;->instance:Lcom/igrs/medialib/VideoManage;

    .line 73
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public putData([B)V
    .locals 5

    .line 84
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/medialib/VideoManage;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/igrs/medialib/VideoManage;->temp:J

    .line 86
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fps rev video  fps:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/igrs/medialib/VideoManage;->count:I

    div-int/lit8 v3, v3, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iput v1, p0, Lcom/igrs/medialib/VideoManage;->count:I

    .line 89
    :cond_0
    iget v0, p0, Lcom/igrs/medialib/VideoManage;->count:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/igrs/medialib/VideoManage;->count:I

    .line 90
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v3, 0x1e

    if-le v0, v3, :cond_1

    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    rem-int/lit8 v0, v0, 0x3c

    if-nez v0, :cond_1

    .line 91
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "rev video  map  size="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v3, 0x258

    if-le v0, v3, :cond_2

    .line 94
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->TAG:Ljava/lang/String;

    const-string v3, "rev video >600 ->clean "

    invoke-static {v0, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 96
    iput-boolean v2, p0, Lcom/igrs/medialib/VideoManage;->needKey:Z

    .line 98
    :cond_2
    iget-boolean v0, p0, Lcom/igrs/medialib/VideoManage;->needKey:Z

    if-eqz v0, :cond_5

    .line 99
    iget-boolean v0, p0, Lcom/igrs/medialib/VideoManage;->hasTime:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    invoke-static {p1, v0}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    .line 102
    :cond_4
    iput-boolean v1, p0, Lcom/igrs/medialib/VideoManage;->needKey:Z

    .line 105
    :cond_5
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setVideoPlayCallBack(Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/igrs/medialib/VideoManage;->videoPlayCallBack:Lcom/igrs/medialib/VideoManage$VideoPlayCallBack;

    return-void
.end method
