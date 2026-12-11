.class Lcom/igrs/medialib/ScreenRecordService$9;
.super Ljava/lang/Object;
.source "ScreenRecordService.java"

# interfaces
.implements Lcom/igrs/audio/OpusRecorder$AudioDataListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService;->audio()V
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

    .line 878
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$9;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioData([B)V
    .locals 1

    .line 881
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 882
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->getScreenRecordCallback()Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;->audio_change([B)V

    :cond_0
    return-void
.end method
