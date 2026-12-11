.class Lcom/igrs/medialib/DecodecThread_adb$1;
.super Landroid/media/MediaCodec$Callback;
.source "DecodecThread_adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/DecodecThread_adb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/DecodecThread_adb;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/DecodecThread_adb;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb$1;->this$0:Lcom/igrs/medialib/DecodecThread_adb;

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

    .line 46
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb$1;->this$0:Lcom/igrs/medialib/DecodecThread_adb;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_adb;->access$000(Lcom/igrs/medialib/DecodecThread_adb;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 47
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb$1;->this$0:Lcom/igrs/medialib/DecodecThread_adb;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_adb;->access$100(Lcom/igrs/medialib/DecodecThread_adb;)V

    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 2

    .line 52
    iget-wide v0, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 4

    const-string p1, "width"

    .line 61
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    const-string v0, "crop-left"

    .line 62
    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "crop-right"

    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr p1, v0

    :cond_0
    const-string v0, "height"

    .line 65
    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    const-string v1, "crop-top"

    .line 66
    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "crop-bottom"

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 67
    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v0, v1

    .line 69
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "H264Decoder   size changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DecodecThread_adb"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_adb$1;->this$0:Lcom/igrs/medialib/DecodecThread_adb;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_adb;->access$200(Lcom/igrs/medialib/DecodecThread_adb;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 71
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_adb$1;->this$0:Lcom/igrs/medialib/DecodecThread_adb;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_adb;->access$200(Lcom/igrs/medialib/DecodecThread_adb;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v1

    invoke-virtual {v1, p1, v0, p2}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    :cond_2
    return-void
.end method
