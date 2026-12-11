.class Lcom/igrs/medialib/PlayView$4;
.super Lcom/igrs/medialib/DecoderCallback;
.source "PlayView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/PlayView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/PlayView;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/PlayView;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-direct {p0}, Lcom/igrs/medialib/DecoderCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public decoderCallback(I)V
    .locals 3

    .line 232
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-----decoderSizeChage->decoderCallback result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public decoderCallback(IFI)V
    .locals 0

    return-void
.end method

.method public decoderSizeChage(IILandroid/media/MediaFormat;)V
    .locals 3

    .line 242
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-----decoderSizeChage->video size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "-----decoderSizeChage->view size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v2}, Lcom/igrs/medialib/PlayView;->access$900(Lcom/igrs/medialib/PlayView;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v1}, Lcom/igrs/medialib/PlayView;->access$1000(Lcom/igrs/medialib/PlayView;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-static {}, Lcom/igrs/medialib/VideoManage;->getInstance()Lcom/igrs/medialib/VideoManage;

    move-result-object p3

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p3, Lcom/igrs/medialib/VideoManage;->videoSize:Landroid/util/Pair;

    .line 245
    iget-object p3, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p3, p1}, Lcom/igrs/medialib/PlayView;->access$1102(Lcom/igrs/medialib/PlayView;I)I

    .line 246
    iget-object p3, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p3, p2}, Lcom/igrs/medialib/PlayView;->access$1202(Lcom/igrs/medialib/PlayView;I)I

    .line 247
    iget-object p3, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p3}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 248
    iget-object p3, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p3}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Lcom/igrs/medialib/PlayView$ISizeChangedListener;->onVideoSizeChanged(II)V

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$4;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-virtual {p1}, Lcom/igrs/medialib/PlayView;->resetSurfaceSize()V

    return-void
.end method

.method public requestKey()V
    .locals 0

    return-void
.end method
