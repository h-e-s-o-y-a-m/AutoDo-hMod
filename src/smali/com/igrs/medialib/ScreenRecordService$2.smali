.class Lcom/igrs/medialib/ScreenRecordService$2;
.super Ljava/lang/Object;
.source "ScreenRecordService.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService;->setDisplayFoldListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordService;

.field final synthetic val$dm:Landroid/hardware/display/DisplayManager;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/hardware/display/DisplayManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$2;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    iput-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$2;->val$dm:Landroid/hardware/display/DisplayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 4

    const-string v0, "setDisplayFoldListener onDisplayChanged displayId: "

    .line 260
    :try_start_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$2;->val$dm:Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    .line 261
    invoke-virtual {v1}, Landroid/view/Display;->getFlags()I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 262
    :goto_0
    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$2;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$800(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v3

    if-eq v3, p1, :cond_1

    if-eqz v2, :cond_1

    const-string v2, "ScreenRecordService"

    .line 263
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", state:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Landroid/view/Display;->getState()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Landroid/view/Display;->getFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$2;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0, p1}, Lcom/igrs/medialib/ScreenRecordService;->access$802(Lcom/igrs/medialib/ScreenRecordService;I)I

    .line 265
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$2;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget v0, v0, Lcom/igrs/medialib/ScreenRecordManager;->screenRecordSize:I

    invoke-static {p1, v0}, Lcom/igrs/medialib/ScreenRecordService;->access$900(Lcom/igrs/medialib/ScreenRecordService;I)Landroid/util/Size;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
