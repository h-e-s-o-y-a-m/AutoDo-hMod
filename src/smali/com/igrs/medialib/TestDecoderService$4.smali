.class Lcom/igrs/medialib/TestDecoderService$4;
.super Ljava/lang/Object;
.source "TestDecoderService.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/TestDecoderService;->showFloatingWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private decodecThread:Lcom/igrs/medialib/DecodecThread;

.field final synthetic this$0:Lcom/igrs/medialib/TestDecoderService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/TestDecoderService;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/igrs/medialib/TestDecoderService$4;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 7

    .line 209
    :try_start_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ScreenRecordService->init->Queue.size:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/TestDecoderService$4;->this$0:Lcom/igrs/medialib/TestDecoderService;

    iget-object p3, p3, Lcom/igrs/medialib/TestDecoderService;->h264Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 210
    new-instance p2, Lcom/igrs/medialib/DecodecThread;

    iget-object p3, p0, Lcom/igrs/medialib/TestDecoderService$4;->this$0:Lcom/igrs/medialib/TestDecoderService;

    iget-object v1, p3, Lcom/igrs/medialib/TestDecoderService;->h264Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance v2, Landroid/view/Surface;

    invoke-direct {v2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    const-string v3, ""

    const-string v4, "video/avc"

    const/4 v5, 0x1

    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$4;->this$0:Lcom/igrs/medialib/TestDecoderService;

    iget-object v6, p1, Lcom/igrs/medialib/TestDecoderService;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Lcom/igrs/medialib/DecodecThread;-><init>(Ljava/util/concurrent/LinkedBlockingQueue;Landroid/view/Surface;Ljava/lang/String;Ljava/lang/String;ZLcom/igrs/medialib/DecoderCallback;)V

    iput-object p2, p0, Lcom/igrs/medialib/TestDecoderService$4;->decodecThread:Lcom/igrs/medialib/DecodecThread;

    .line 212
    invoke-virtual {p2}, Lcom/igrs/medialib/DecodecThread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ScreenRecordService  AAAAAAAA-----onStartCommand surfaceCreated e:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 215
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
