.class Lcom/igrs/medialib/ScreenRecordService$1;
.super Landroid/view/OrientationEventListener;
.source "ScreenRecordService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field oldangle:I

.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/content/Context;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 6

    const-string v0, "ScreenRecordService>----------angle:"

    const-string v1, "ScreenRecordService>----------angle:"

    const/4 v2, -0x1

    if-ne p1, v2, :cond_0

    return-void

    :cond_0
    const/16 v2, 0x15e

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-gt p1, v2, :cond_4

    const/16 v2, 0xa

    if-ge p1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v2, 0x50

    if-le p1, v2, :cond_2

    const/16 v2, 0x64

    if-ge p1, v2, :cond_2

    .line 175
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    const/4 v2, 0x3

    invoke-static {p1, v2}, Lcom/igrs/medialib/ScreenRecordService;->access$002(Lcom/igrs/medialib/ScreenRecordService;I)I

    goto :goto_1

    :cond_2
    const/16 v2, 0xaa

    if-le p1, v2, :cond_3

    const/16 v2, 0xbe

    if-ge p1, v2, :cond_3

    .line 178
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1, v3}, Lcom/igrs/medialib/ScreenRecordService;->access$002(Lcom/igrs/medialib/ScreenRecordService;I)I

    goto :goto_1

    :cond_3
    const/16 v2, 0x104

    if-le p1, v2, :cond_5

    const/16 v2, 0x118

    if-ge p1, v2, :cond_5

    .line 181
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lcom/igrs/medialib/ScreenRecordService;->access$002(Lcom/igrs/medialib/ScreenRecordService;I)I

    goto :goto_1

    .line 172
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1, v4}, Lcom/igrs/medialib/ScreenRecordService;->access$002(Lcom/igrs/medialib/ScreenRecordService;I)I

    .line 183
    :cond_5
    :goto_1
    iget p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v2}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v2

    if-eq p1, v2, :cond_9

    .line 184
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result p1

    iput p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    .line 185
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$100(Lcom/igrs/medialib/ScreenRecordService;)V

    .line 186
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$200(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 187
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$300(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 188
    iget p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    if-eqz p1, :cond_9

    .line 189
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$400(Lcom/igrs/medialib/ScreenRecordService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 190
    :try_start_0
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$500(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v1

    if-eq v1, v3, :cond_6

    const-string v1, "ScreenRecordService"

    .line 191
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " canDetectOrientation:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService$1;->canDetectOrientation()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 193
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$200(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result v1

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v2}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v2

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$600(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v3

    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v5}, Lcom/igrs/medialib/ScreenRecordService;->access$700(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v5

    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 194
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 197
    :cond_6
    monitor-exit p1

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 201
    :cond_7
    iget p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    if-eqz p1, :cond_9

    .line 202
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordService;->access$400(Lcom/igrs/medialib/ScreenRecordService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 203
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$500(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v0

    if-eq v0, v3, :cond_8

    const-string v0, "ScreenRecordService"

    .line 204
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->oldangle:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " canDetectOrientation:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/igrs/medialib/ScreenRecordService$1;->canDetectOrientation()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 206
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$200(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result v1

    iget-object v2, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v2}, Lcom/igrs/medialib/ScreenRecordService;->access$000(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v2

    iget-object v3, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v3}, Lcom/igrs/medialib/ScreenRecordService;->access$600(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v3

    iget-object v5, p0, Lcom/igrs/medialib/ScreenRecordService$1;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v5}, Lcom/igrs/medialib/ScreenRecordService;->access$700(Lcom/igrs/medialib/ScreenRecordService;)I

    move-result v5

    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/igrs/medialib/ScreenRecordManager;->rotation_change(ZIII)V

    .line 207
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/igrs/medialib/ScreenRecordManager;->setPause(Z)V

    .line 210
    :cond_8
    monitor-exit p1

    goto :goto_2

    :catchall_1
    move-exception v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    :cond_9
    :goto_2
    return-void
.end method
