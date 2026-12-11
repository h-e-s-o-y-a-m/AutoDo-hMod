.class Lcom/igrs/medialib/ScreenRecordService$3;
.super Landroid/database/ContentObserver;
.source "ScreenRecordService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService;->registerRotationObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordService;Landroid/os/Handler;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$3;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2

    .line 312
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordService$3;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->isAutoRotateEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordService;->access$302(Lcom/igrs/medialib/ScreenRecordService;Z)Z

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u81ea\u52a8\u65cb\u8f6c\u8bbe\u7f6e\u5df2\u6539\u53d8: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordService$3;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordService;->access$300(Lcom/igrs/medialib/ScreenRecordService;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u5f00\u542f"

    goto :goto_0

    :cond_0
    const-string v1, "\u5173\u95ed"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selfChange:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ScreenRecordService"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
