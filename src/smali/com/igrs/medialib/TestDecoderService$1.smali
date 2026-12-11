.class Lcom/igrs/medialib/TestDecoderService$1;
.super Ljava/lang/Object;
.source "TestDecoderService.java"

# interfaces
.implements Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/TestDecoderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/TestDecoderService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/TestDecoderService;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/igrs/medialib/TestDecoderService$1;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public audio_change([B)V
    .locals 0

    return-void
.end method

.method public brightness_change(I)V
    .locals 0

    return-void
.end method

.method public cmd_change(Ljava/lang/String;)V
    .locals 2

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService ScreenRecordCallback cmd_change->data:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public rotation_change(ZIII)V
    .locals 0

    .line 137
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "ScreenRecordService ScreenRecordCallback rotation_change->rotation:"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public screen_change(I)V
    .locals 0

    return-void
.end method

.method public screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V
    .locals 2

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService ScreenRecordCallback screen_state_change->state:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->ordinal()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public video_change([B)V
    .locals 1

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService$1;->this$0:Lcom/igrs/medialib/TestDecoderService;

    iget-object v0, v0, Lcom/igrs/medialib/TestDecoderService;->h264Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
