.class Lcom/igrs/audio/AudioDecode$1;
.super Landroid/media/MediaCodec$Callback;
.source "AudioDecode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/audio/AudioDecode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/audio/AudioDecode;


# direct methods
.method constructor <init>(Lcom/igrs/audio/AudioDecode;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 0

    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 0

    .line 31
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    invoke-static {p1}, Lcom/igrs/audio/AudioDecode;->access$000(Lcom/igrs/audio/AudioDecode;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 32
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    invoke-static {p1}, Lcom/igrs/audio/AudioDecode;->access$100(Lcom/igrs/audio/AudioDecode;)V

    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 2

    .line 38
    :try_start_0
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    iget-object p1, p1, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    iget-object v0, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    iget-object v0, v0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p2}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget p3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p3, v1}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 39
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode$1;->this$0:Lcom/igrs/audio/AudioDecode;

    iget-object p1, p1, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 0

    return-void
.end method
