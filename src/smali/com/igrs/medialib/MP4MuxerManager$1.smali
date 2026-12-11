.class Lcom/igrs/medialib/MP4MuxerManager$1;
.super Ljava/lang/Object;
.source "MP4MuxerManager.java"

# interfaces
.implements Lcom/igrs/mp4/AudioEnCoderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/MP4MuxerManager;->startRecord(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/MP4MuxerManager;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/MP4MuxerManager;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAudioBuffer(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v0}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 83
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v0}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/igrs/mp4/Mp4Muxer;->writeAudioData(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_0
    return-void
.end method

.method public getOutputFormat(Landroid/media/MediaFormat;)V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v0}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v0}, Lcom/igrs/medialib/MP4MuxerManager;->access$200(Lcom/igrs/medialib/MP4MuxerManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getOutputFormat format:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/igrs/medialib/MP4MuxerManager$1;->this$0:Lcom/igrs/medialib/MP4MuxerManager;

    invoke-static {v0}, Lcom/igrs/medialib/MP4MuxerManager;->access$100(Lcom/igrs/medialib/MP4MuxerManager;)Lcom/igrs/mp4/Mp4Muxer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/mp4/Mp4Muxer;->addAudioTrack(Landroid/media/MediaFormat;)V

    :cond_0
    return-void
.end method
