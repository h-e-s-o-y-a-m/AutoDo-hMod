.class Lcom/igrs/medialib/ScreenRecordService$6;
.super Landroid/hardware/display/VirtualDisplay$Callback;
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

    .line 673
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$6;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0}, Landroid/hardware/display/VirtualDisplay$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPaused()V
    .locals 2

    .line 676
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onPaused()V

    const-string v0, "ScreenRecordService"

    const-string v1, "mVirtualDisplayCallback onPaused"

    .line 677
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResumed()V
    .locals 2

    .line 682
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onResumed()V

    const-string v0, "ScreenRecordService"

    const-string v1, "mVirtualDisplayCallback onResumed"

    .line 683
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStopped()V
    .locals 2

    const-string v0, "ScreenRecordService"

    const-string v1, "mVirtualDisplayCallback onStopped"

    .line 697
    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    invoke-super {p0}, Landroid/hardware/display/VirtualDisplay$Callback;->onStopped()V

    .line 699
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->isExit()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 700
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$6;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordService;->stopSelf()V

    :cond_0
    return-void
.end method
