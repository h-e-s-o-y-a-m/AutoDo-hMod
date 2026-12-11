.class Lcom/igrs/medialib/DecodecThread_car$1;
.super Landroid/media/MediaCodec$Callback;
.source "DecodecThread_car.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/DecodecThread_car;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/DecodecThread_car;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/DecodecThread_car;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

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

    .line 41
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_car;->access$000(Lcom/igrs/medialib/DecodecThread_car;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 2

    .line 48
    :try_start_0
    iget-wide v0, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 2

    .line 59
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/DecodecThread_car;->access$102(Lcom/igrs/medialib/DecodecThread_car;I)I

    const-string p1, "crop-left"

    .line 60
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 61
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/DecodecThread_car;->access$102(Lcom/igrs/medialib/DecodecThread_car;I)I

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/DecodecThread_car;->access$202(Lcom/igrs/medialib/DecodecThread_car;I)I

    const-string p1, "crop-top"

    .line 64
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "crop-bottom"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/DecodecThread_car;->access$202(Lcom/igrs/medialib/DecodecThread_car;I)I

    .line 67
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "H264Decoder   size changed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_car;->access$100(Lcom/igrs/medialib/DecodecThread_car;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_car;->access$200(Lcom/igrs/medialib/DecodecThread_car;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DecodecThread_bak"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_car;->access$300(Lcom/igrs/medialib/DecodecThread_car;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 69
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_car;->access$300(Lcom/igrs/medialib/DecodecThread_car;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_car;->access$100(Lcom/igrs/medialib/DecodecThread_car;)I

    move-result v0

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car$1;->this$0:Lcom/igrs/medialib/DecodecThread_car;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_car;->access$200(Lcom/igrs/medialib/DecodecThread_car;)I

    move-result v1

    invoke-virtual {p1, v0, v1, p2}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    :cond_2
    return-void
.end method
