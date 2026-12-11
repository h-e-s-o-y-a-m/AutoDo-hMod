.class Lcom/igrs/freelink/service/KeepAliveService$1;
.super Ljava/lang/Object;
.source "KeepAliveService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/service/KeepAliveService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/KeepAliveService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/KeepAliveService;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService$1;->this$0:Lcom/igrs/freelink/service/KeepAliveService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 104
    :goto_0
    iget-object v0, p0, Lcom/igrs/freelink/service/KeepAliveService$1;->this$0:Lcom/igrs/freelink/service/KeepAliveService;

    invoke-static {v0}, Lcom/igrs/freelink/service/KeepAliveService;->access$000(Lcom/igrs/freelink/service/KeepAliveService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "KeepAliveService thread------------tcp_connected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-wide/16 v0, 0x1388

    .line 114
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 116
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    return-void
.end method
