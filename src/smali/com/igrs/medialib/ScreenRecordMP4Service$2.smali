.class Lcom/igrs/medialib/ScreenRecordMP4Service$2;
.super Landroid/hardware/display/VirtualDisplay$Callback;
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

    .line 410
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-direct {p0}, Landroid/hardware/display/VirtualDisplay$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPaused()V
    .locals 2

    .line 413
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onPaused()V

    const-string v0, "ScreenRecordMP4Service"

    const-string v1, "mVirtualDisplayCallback onPaused"

    .line 414
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResumed()V
    .locals 2

    .line 419
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onResumed()V

    const-string v0, "ScreenRecordMP4Service"

    const-string v1, "mVirtualDisplayCallback onResumed"

    .line 420
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStopped()V
    .locals 4

    const-string v0, "ScreenRecordMP4Service"

    const-string v1, "mVirtualDisplayCallback onStopped"

    .line 425
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onStopped()V

    .line 427
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 428
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/MediaRecorder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 429
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/MediaRecorder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 430
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service;)Landroid/media/MediaRecorder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 432
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 433
    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "video/mp4"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 432
    invoke-static {v0, v1, v2, v3}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 436
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service;->stopSelf()V

    :cond_1
    return-void
.end method
