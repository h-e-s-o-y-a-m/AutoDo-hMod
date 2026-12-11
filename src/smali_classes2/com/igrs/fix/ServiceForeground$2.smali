.class Lcom/igrs/fix/ServiceForeground$2;
.super Ljava/lang/Object;
.source "ServiceForeground.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/fix/ServiceForeground;->disconnect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 114
    :try_start_0
    const-string v0, "\u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u0438\u0437 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f"

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 115
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->setOperate_device(Lcom/igrs/freelink/entity/Device;)V

    .line 118
    const/4 v2, 0x1

    sput-boolean v2, Lcom/igrs/util/Common;->isMyStopScreenCapture:Z

    .line 119
    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    goto :goto_1

    .line 116
    :cond_1
    :goto_0
    return-void

    .line 120
    :catchall_0
    move-exception v0

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disconnect: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 123
    :goto_1
    return-void
.end method
