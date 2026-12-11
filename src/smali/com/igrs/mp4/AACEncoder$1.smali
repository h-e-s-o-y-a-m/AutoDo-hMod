.class Lcom/igrs/mp4/AACEncoder$1;
.super Ljava/lang/Thread;
.source "AACEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/mp4/AACEncoder;->startAudioEncode()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/mp4/AACEncoder;


# direct methods
.method constructor <init>(Lcom/igrs/mp4/AACEncoder;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "===liuguodong=====Audio \u7f16\u7801\u7ebf\u7a0b \u542f\u52a8..."

    .line 88
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/mp4/AACEncoder;->access$002(Lcom/igrs/mp4/AACEncoder;Z)Z

    .line 91
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v1}, Lcom/igrs/mp4/AACEncoder;->access$100(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaFormat;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 92
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 94
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/mp4/AACEncoder;->access$302(Lcom/igrs/mp4/AACEncoder;[Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    .line 95
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/mp4/AACEncoder;->access$402(Lcom/igrs/mp4/AACEncoder;[Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;

    .line 96
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    invoke-static {v0, v1}, Lcom/igrs/mp4/AACEncoder;->access$502(Lcom/igrs/mp4/AACEncoder;Landroid/media/MediaCodec$BufferInfo;)Landroid/media/MediaCodec$BufferInfo;

    .line 97
    :goto_0
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$600(Lcom/igrs/mp4/AACEncoder;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$700(Lcom/igrs/mp4/AACEncoder;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 100
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-virtual {v1, v0}, Lcom/igrs/mp4/AACEncoder;->encodeAudioData([B)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 106
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 108
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 110
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    .line 111
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0, v3}, Lcom/igrs/mp4/AACEncoder;->access$202(Lcom/igrs/mp4/AACEncoder;Landroid/media/MediaCodec;)Landroid/media/MediaCodec;

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder$1;->this$0:Lcom/igrs/mp4/AACEncoder;

    invoke-static {v0}, Lcom/igrs/mp4/AACEncoder;->access$700(Lcom/igrs/mp4/AACEncoder;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    const-string v0, "= =lgd= ==Audio \u7f16\u7801\u7ebf\u7a0b \u9000\u51fa..."

    .line 114
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
