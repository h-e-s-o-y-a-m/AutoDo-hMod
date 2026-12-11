.class Lcom/igrs/medialib/ScreenRecordService$5;
.super Landroid/content/BroadcastReceiver;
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

    .line 380
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 385
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.SCREEN_OFF"

    .line 388
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "ScreenRecordService"

    if-eqz v0, :cond_0

    const-string p1, "ScreenRecordService->broadcastReceiver->ACTION_SCREEN_OFF"

    .line 389
    invoke-static {v1, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/igrs/medialib/ScreenRecordService;->access$1000(Lcom/igrs/medialib/ScreenRecordService;Z)V

    .line 391
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 392
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    const/4 p2, 0x3

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto/16 :goto_0

    :cond_0
    const-string v0, "android.intent.action.SCREEN_ON"

    .line 394
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_4

    const-string p2, "keyguard"

    .line 395
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/KeyguardManager;

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ScreenRecordService->broadcastReceiver->ACTION_SCREEN_ON\n inKeyguardRestrictedInputMode:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n isKeyguardSecure:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isKeyguardSecure()Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n isKeyguardLocked:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n isDeviceLocked:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/igrs/medialib/ScreenRecordService;->access$1000(Lcom/igrs/medialib/ScreenRecordService;Z)V

    .line 398
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 399
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p2

    const/4 v0, 0x4

    invoke-interface {p2, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    .line 401
    :cond_1
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->isScreenHasKey(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->isScreenLocked(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 402
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 403
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    const/4 p2, 0x5

    invoke-interface {p1, p2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto :goto_0

    .line 405
    :cond_2
    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->isScreenLocked(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/igrs/medialib/ScreenRecordService$5;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-virtual {p2, p1}, Lcom/igrs/medialib/ScreenRecordService;->isScreenHasKey(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 406
    :cond_3
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 407
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    invoke-interface {p1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    goto :goto_0

    :cond_4
    const-string p1, "android.intent.action.USER_PRESENT"

    .line 410
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "ScreenRecordService->broadcastReceiver->ACTION_USER_PRESENT"

    .line 411
    invoke-static {v1, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 413
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    invoke-interface {p1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_change(I)V

    :cond_5
    :goto_0
    return-void
.end method
