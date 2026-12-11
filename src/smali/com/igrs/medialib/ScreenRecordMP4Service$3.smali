.class Lcom/igrs/medialib/ScreenRecordMP4Service$3;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenRecordMP4Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordMP4Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordMP4Service;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 6

    const-string v0, "ScreenRecordService->callback  virtualDisplay is null "

    .line 443
    invoke-super {p0}, Landroid/media/projection/MediaProjection$Callback;->onStop()V

    .line 444
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$200(Lcom/igrs/medialib/ScreenRecordMP4Service;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u6295\u5c4f\u7ed3\u675f"

    goto :goto_0

    :cond_0
    const-string v1, "\u6295\u5c4f\u5f02\u5e38"

    :goto_0
    const-string v2, "ScreenRecordService->Callback->onStop-> isExit:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScreenRecordMP4Service"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$300(Lcom/igrs/medialib/ScreenRecordMP4Service;)V

    const/4 v1, 0x0

    .line 447
    :try_start_0
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$400(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 448
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$400(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/projection/MediaProjection;->stop()V

    .line 449
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$400(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    iget-object v4, v4, Lcom/igrs/medialib/ScreenRecordMP4Service;->callback:Landroid/media/projection/MediaProjection$Callback;

    invoke-virtual {v3, v4}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    .line 450
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v3, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$402(Lcom/igrs/medialib/ScreenRecordMP4Service;Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;

    const-string v3, "ScreenRecordService->callback  mediaProjection "

    .line 451
    invoke-static {v2, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 454
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ScreenRecordService->callback  mediaProjection e:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 459
    :cond_1
    :goto_1
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$500(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$500(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 461
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$500(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 462
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$502(Lcom/igrs/medialib/ScreenRecordMP4Service;Landroid/hardware/display/VirtualDisplay;)Landroid/hardware/display/VirtualDisplay;

    const-string v0, "ScreenRecordService->callback  virtualDisplay"

    .line 463
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 466
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ScreenRecordService->callback  virtualDisplay e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 471
    :cond_3
    :goto_3
    :try_start_2
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$600(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 472
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$600(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 473
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$602(Lcom/igrs/medialib/ScreenRecordMP4Service;Landroid/view/Surface;)Landroid/view/Surface;

    const-string v0, "ScreenRecordService->callback  surface"

    .line 474
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 477
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->callback  surface e:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_4
    return-void
.end method
