.class Lcom/igrs/medialib/MP4MuxerManager$VideoThread;
.super Ljava/lang/Thread;
.source "MP4MuxerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/MP4MuxerManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VideoThread"
.end annotation


# instance fields
.field private bytes_time:[B

.field private findFirstKey:Z

.field private h264Data:[B

.field private h264_has_time:Z

.field final synthetic this$0:Lcom/igrs/medialib/MP4MuxerManager;


# direct methods
.method private constructor <init>(Lcom/igrs/medialib/MP4MuxerManager;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    .line 165
    iput-boolean p1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->findFirstKey:Z

    const/4 p1, 0x1

    .line 166
    iput-boolean p1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264_has_time:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/medialib/MP4MuxerManager;Lcom/igrs/medialib/MP4MuxerManager$1;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;-><init>(Lcom/igrs/medialib/MP4MuxerManager;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 172
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x0

    .line 173
    iput-boolean v0, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->findFirstKey:Z

    .line 174
    :catch_0
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v1}, Lcom/igrs/medialib/MP4MuxerManager;->access$300(Lcom/igrs/medialib/MP4MuxerManager;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 176
    :try_start_0
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v1}, Lcom/igrs/medialib/MP4MuxerManager;->access$400(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_0

    .line 178
    :cond_1
    :goto_1
    iget-boolean v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->findFirstKey:Z

    const/16 v3, 0x8

    if-nez v2, :cond_3

    .line 179
    iget-boolean v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264_has_time:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v3, v0

    :goto_2
    invoke-static {v1, v3}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v2

    iput-boolean v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->findFirstKey:Z

    if-nez v2, :cond_1

    .line 181
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v1}, Lcom/igrs/medialib/MP4MuxerManager;->access$400(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_1

    .line 184
    :cond_3
    iget-boolean v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264_has_time:Z

    if-eqz v2, :cond_4

    new-array v2, v3, [B

    .line 185
    iput-object v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->bytes_time:[B

    .line 186
    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 189
    array-length v2, v1

    sub-int/2addr v2, v3

    new-array v2, v2, [B

    iput-object v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264Data:[B

    .line 190
    array-length v4, v1

    sub-int/2addr v4, v3

    invoke-static {v1, v3, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_3

    .line 192
    :cond_4
    iput-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264Data:[B

    .line 195
    :goto_3
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264Data:[B

    invoke-static {v1}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v1

    if-eqz v1, :cond_5

    .line 197
    aget v2, v1, v0

    const/4 v3, 0x1

    .line 198
    aget v1, v1, v3

    .line 199
    iget-object v3, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v3}, Lcom/igrs/medialib/MP4MuxerManager;->access$200(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "w:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ",h:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    :cond_5
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v1}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264Data:[B

    array-length v1, v1

    if-lez v1, :cond_0

    .line 202
    iget-object v1, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v1}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/MP4MuxerManager$VideoThread;->h264Data:[B

    const/16 v3, 0x780

    const/16 v4, 0x438

    invoke-virtual {v1, v2, v3, v4}, Lcom/igrs/mp4/Mp4Muxer;->writeVideoData([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :cond_6
    return-void
.end method
