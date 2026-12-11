.class Lcom/igrs/medialib/ScreenCaptureActivity$1;
.super Ljava/lang/Object;
.source "ScreenCaptureActivity.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenCaptureActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenCaptureActivity;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenCaptureActivity;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity$1;->this$0:Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 261
    iget-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity$1;->this$0:Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->access$000(Lcom/igrs/medialib/ScreenCaptureActivity;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 262
    invoke-static {}, Lcom/igrs/medialib/ScreenCaptureActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    const-string v0, "exitHandler"

    invoke-static {p1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 264
    iget-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity$1;->this$0:Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->access$200(Lcom/igrs/medialib/ScreenCaptureActivity;)I

    move-result p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 265
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    goto :goto_0

    .line 266
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity$1;->this$0:Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->access$200(Lcom/igrs/medialib/ScreenCaptureActivity;)I

    move-result p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 267
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object p1

    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-interface {p1, v0}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V

    .line 270
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/igrs/medialib/ScreenCaptureActivity$1;->this$0:Lcom/igrs/medialib/ScreenCaptureActivity;

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenCaptureActivity;->finish()V

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
