.class Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;
.super Landroid/hardware/display/VirtualDisplay$Callback;
.source "ScreenRecordMP4Service_sys.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordMP4Service_sys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-direct {p0}, Landroid/hardware/display/VirtualDisplay$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPaused()V
    .locals 2

    .line 379
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onPaused()V

    const-string v0, "ScreenRecordMP4Service_sys"

    const-string v1, "mVirtualDisplayCallback onPaused"

    .line 380
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResumed()V
    .locals 2

    .line 385
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onResumed()V

    const-string v0, "ScreenRecordMP4Service_sys"

    const-string v1, "mVirtualDisplayCallback onResumed"

    .line 386
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStopped()V
    .locals 2

    .line 391
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onStopped()V

    .line 392
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 394
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/media/MediaRecorder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 395
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/media/MediaRecorder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 396
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$000(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/media/MediaRecorder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$2;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->stopSelf()V

    :cond_1
    const-string v0, "ScreenRecordMP4Service_sys"

    const-string v1, "mVirtualDisplayCallback onStopped"

    .line 400
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
