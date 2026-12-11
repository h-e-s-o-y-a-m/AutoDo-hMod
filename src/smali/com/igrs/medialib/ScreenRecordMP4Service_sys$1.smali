.class Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;
.super Ljava/lang/Object;
.source "ScreenRecordMP4Service_sys.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordMP4Service_sys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exitHandler---->TYPE_EXIT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenRecordMP4Service_sys"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    iget-object v0, v0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->exitHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 153
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 154
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$1;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-virtual {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->stopSelf()V

    :cond_0
    return v1
.end method
