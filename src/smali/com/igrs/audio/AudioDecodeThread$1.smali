.class Lcom/igrs/audio/AudioDecodeThread$1;
.super Landroid/media/MediaCodec$Callback;
.source "AudioDecodeThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/audio/AudioDecodeThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/audio/AudioDecodeThread;


# direct methods
.method constructor <init>(Lcom/igrs/audio/AudioDecodeThread;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 2

    .line 50
    invoke-static {}, Lcom/igrs/audio/AudioDecodeThread;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onError size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    invoke-static {v1}, Lcom/igrs/audio/AudioDecodeThread;->access$000(Lcom/igrs/audio/AudioDecodeThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/media/MediaCodec$CodecException;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 0

    .line 38
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    invoke-static {p1}, Lcom/igrs/audio/AudioDecodeThread;->access$000(Lcom/igrs/audio/AudioDecodeThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 2

    .line 43
    invoke-static {}, Lcom/igrs/audio/AudioDecodeThread;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onOutputBufferAvailable outIndex:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " intputBufferQueue size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    invoke-static {v1}, Lcom/igrs/audio/AudioDecodeThread;->access$000(Lcom/igrs/audio/AudioDecodeThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    iget-object p1, p1, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    iget-object v0, v0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p2}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget p3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p3, v1}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 45
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread$1;->this$0:Lcom/igrs/audio/AudioDecodeThread;

    iget-object p1, p1, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 0

    return-void
.end method
