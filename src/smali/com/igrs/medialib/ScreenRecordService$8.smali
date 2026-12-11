.class Lcom/igrs/medialib/ScreenRecordService$8;
.super Ljava/lang/Object;
.source "ScreenRecordService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/ScreenRecordService;->onDestroy()V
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

    .line 762
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordService$8;->this$0:Lcom/igrs/medialib/ScreenRecordService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 765
    invoke-static {}, Lcom/igrs/audio/OpusRecorder;->getInstance()Lcom/igrs/audio/OpusRecorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/audio/OpusRecorder;->stop()V

    .line 766
    invoke-static {}, Lcom/igrs/medialib/AndroidBKRecorder;->getInstance()Lcom/igrs/medialib/AndroidBKRecorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/medialib/AndroidBKRecorder;->stop()V

    return-void
.end method
