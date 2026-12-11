.class Lcom/igrs/medialib/ScreenRecordService$7;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenRecordService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordService;)V
    .locals 0

    .line 704
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapturedContentVisibilityChanged(Z)V
    .locals 2

    .line 707
    invoke-super {p0, p1}, Landroid/media/projection/MediaProjection$Callback;->onCapturedContentVisibilityChanged(Z)V

    if-eqz p1, :cond_0

    const-string v0, "\u53ef\u89c1"

    goto :goto_0

    :cond_0
    const-string v0, "\u4e0d\u53ef\u89c1"

    :goto_0
    const-string v1, "ScreenRecordService->Callback->onCapturedContentVisibilityChanged-> isVisible:"

    .line 708
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordService"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 709
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    return-void
.end method

.method public onStop()V
    .locals 6

    const-string v0, "ScreenRecordService->callback  virtualDisplay is null "

    .line 714
    invoke-super {p0}, Landroid/media/projection/MediaProjection$Callback;->onStop()V

    .line 715
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$1100(Lcom/igrs/medialib/ScreenRecordService;)Z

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

    const-string v2, "ScreenRecordService"

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 720
    :try_start_0
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$1200(Lcom/igrs/medialib/ScreenRecordService;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 721
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$1200(Lcom/igrs/medialib/ScreenRecordService;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/projection/MediaProjection;->stop()V

    .line 722
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$1200(Lcom/igrs/medialib/ScreenRecordService;)Landroid/media/projection/MediaProjection;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    .line 723
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3, v1}, Lcom/igrs/medialib/ScreenRecordService;->access$1202(Lcom/igrs/medialib/ScreenRecordService;Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;

    const-string v3, "ScreenRecordService->callback  mediaProjection "

    .line 724
    invoke-static {v2, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 727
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

    .line 728
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 732
    :cond_1
    :goto_1
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1300(Lcom/igrs/medialib/ScreenRecordService;)Landroid/hardware/display/VirtualDisplay;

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

    .line 733
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1300(Lcom/igrs/medialib/ScreenRecordService;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 734
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1300(Lcom/igrs/medialib/ScreenRecordService;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 735
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordService;->access$1302(Lcom/igrs/medialib/ScreenRecordService;Landroid/hardware/display/VirtualDisplay;)Landroid/hardware/display/VirtualDisplay;

    const-string v0, "ScreenRecordService->callback  virtualDisplay"

    .line 736
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 739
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

    .line 740
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 744
    :cond_3
    :goto_3
    :try_start_2
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1400(Lcom/igrs/medialib/ScreenRecordService;)Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 745
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1400(Lcom/igrs/medialib/ScreenRecordService;)Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 746
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$7;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordService;->access$1402(Lcom/igrs/medialib/ScreenRecordService;Landroid/view/Surface;)Landroid/view/Surface;

    const-string v0, "ScreenRecordService->callback  surface"

    .line 747
    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 750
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

    .line 751
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_4
    return-void
.end method
