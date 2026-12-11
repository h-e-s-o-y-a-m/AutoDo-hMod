.class Lcom/igrs/medialib/ScreenRecordService_sys$1;
.super Landroid/view/OrientationEventListener;
.source "ScreenRecordService_sys.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService_sys;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field angle:I

.field oldangle:I

.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordService_sys;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordService_sys;Landroid/content/Context;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 5

    const-string v0, "ScreenRecordService>----------angle:"

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x15e

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-gt p1, v1, :cond_4

    const/16 v1, 0xa

    if-ge p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x50

    if-le p1, v1, :cond_2

    const/16 v1, 0x64

    if-ge p1, v1, :cond_2

    const/4 p1, 0x3

    .line 147
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    goto :goto_1

    :cond_2
    const/16 v1, 0xaa

    if-le p1, v1, :cond_3

    const/16 v1, 0xbe

    if-ge p1, v1, :cond_3

    .line 150
    iput v2, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    goto :goto_1

    :cond_3
    const/16 v1, 0x104

    if-le p1, v1, :cond_5

    const/16 v1, 0x118

    if-ge p1, v1, :cond_5

    const/4 p1, 0x1

    .line 153
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    goto :goto_1

    .line 144
    :cond_4
    :goto_0
    iput v3, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    .line 155
    :cond_5
    :goto_1
    iget p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->oldangle:I

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    if-eq p1, v1, :cond_7

    .line 156
    iput v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->oldangle:I

    if-eqz v1, :cond_7

    .line 158
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService_sys;->access$000(Lcom/igrs/medialib/ScreenRecordService_sys;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 159
    :try_start_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService_sys;->access$100(Lcom/igrs/medialib/ScreenRecordService_sys;)Z

    move-result v1

    if-nez v1, :cond_6

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    if-eq v1, v2, :cond_6

    const-string v1, "ScreenRecordService_sys"

    .line 160
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->oldangle:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " canDetectOrientation:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService_sys$1;->canDetectOrientation()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 162
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->angle:I

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-static {v2}, Lcom/igrs/medialib/ScreenRecordService_sys;->access$200(Lcom/igrs/medialib/ScreenRecordService_sys;)I

    move-result v2

    iget-object v4, p0, Lcom/igrs/medialib/ScreenRecordService_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-static {v4}, Lcom/igrs/medialib/ScreenRecordService_sys;->access$300(Lcom/igrs/medialib/ScreenRecordService_sys;)I

    move-result v4

    invoke-virtual {v0, v3, v1, v2, v4}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 163
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 166
    :cond_6
    monitor-exit p1

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_7
    :goto_2
    return-void
.end method
