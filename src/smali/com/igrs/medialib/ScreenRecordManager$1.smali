.class Lcom/igrs/medialib/ScreenRecordManager$1;
.super Ljava/lang/Object;
.source "ScreenRecordManager.java"

# interfaces
.implements Lcom/igrs/medialib/EncodeThread$EncoderCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordManager;->getSurface(FF)Landroid/view/Surface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordManager;

.field final synthetic val$height:F

.field final synthetic val$width:F


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordManager;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 417
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    iput p2, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$width:F

    iput p3, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$height:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V
    .locals 5

    .line 428
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordManager;->access$000(Lcom/igrs/medialib/ScreenRecordManager;)I

    move-result v0

    const/4 v1, 0x2

    const-string v2, "ScreenRecordManager"

    if-le v0, v1, :cond_1

    .line 429
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/medialib/ScreenRecordManager;->access$002(Lcom/igrs/medialib/ScreenRecordManager;I)I

    .line 430
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordManager;->access$100(Lcom/igrs/medialib/ScreenRecordManager;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string p1, "STATE_ENCODE_ERROR \u7f16\u7801\u5668\u7f16\u7801\u9519\u8bef\u4e86"

    .line 431
    invoke-static {v2, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordManager;->access$100(Lcom/igrs/medialib/ScreenRecordManager;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_0
    return-void

    .line 436
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {v0}, Lcom/igrs/medialib/ScreenRecordManager;->access$008(Lcom/igrs/medialib/ScreenRecordManager;)I

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->encodeStateChange stateEnum:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isSystem:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordManager;->access$200(Lcom/igrs/medialib/ScreenRecordManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isScreenRecording:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v1

    iget-object v1, v1, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    invoke-virtual {p1}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->ordinal()I

    move-result v0

    sget-object v1, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-virtual {v1}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 439
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/medialib/ScreenRecordManager;->isScreenRecording:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 440
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordManager;->access$200(Lcom/igrs/medialib/ScreenRecordManager;)Z

    move-result p1

    const-string v0, "height"

    const-string v1, "width"

    if-eqz p1, :cond_2

    .line 441
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object p1

    new-instance v2, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v3

    const-class v4, Lcom/igrs/medialib/ScreenRecordService_sys;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget v3, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$width:F

    .line 442
    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    move-result-object v1

    iget v2, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$height:F

    .line 443
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    move-result-object v0

    .line 441
    invoke-virtual {p1, v0}, Landroid/app/Application;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 446
    :cond_2
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object p1

    new-instance v2, Landroid/content/Intent;

    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v3

    const-class v4, Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget v3, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$width:F

    .line 447
    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    move-result-object v1

    iget v2, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->val$height:F

    .line 448
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    move-result-object v0

    .line 446
    invoke-virtual {p1, v0}, Landroid/app/Application;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 452
    :cond_3
    invoke-virtual {p1}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->ordinal()I

    move-result p1

    sget-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_FALSE:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_4

    .line 453
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordManager;->access$100(Lcom/igrs/medialib/ScreenRecordManager;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string p1, "STATE_ENCODE_ERROR \u7f16\u7801\u5668\u542f\u52a8\u5931\u8d25"

    .line 454
    invoke-static {v2, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordManager;->access$100(Lcom/igrs/medialib/ScreenRecordManager;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public sendVideoMessage([B)V
    .locals 2

    .line 420
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordManager$1;->this$0:Lcom/igrs/medialib/ScreenRecordManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->access$002(Lcom/igrs/medialib/ScreenRecordManager;I)I

    .line 421
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 422
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->video_change([B)V

    :cond_0
    return-void
.end method
