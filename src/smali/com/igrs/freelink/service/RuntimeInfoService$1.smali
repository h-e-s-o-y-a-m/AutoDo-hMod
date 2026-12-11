.class Lcom/igrs/freelink/service/RuntimeInfoService$1;
.super Ljava/lang/Object;
.source "RuntimeInfoService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/RuntimeInfoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/RuntimeInfoService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/RuntimeInfoService;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/igrs/freelink/service/RuntimeInfoService$1;->this$0:Lcom/igrs/freelink/service/RuntimeInfoService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 102
    iget-object p1, p0, Lcom/igrs/freelink/service/RuntimeInfoService$1;->this$0:Lcom/igrs/freelink/service/RuntimeInfoService;

    invoke-static {p1}, Lcom/igrs/freelink/service/RuntimeInfoService;->access$000(Lcom/igrs/freelink/service/RuntimeInfoService;)V

    .line 103
    iget-object p1, p0, Lcom/igrs/freelink/service/RuntimeInfoService$1;->this$0:Lcom/igrs/freelink/service/RuntimeInfoService;

    invoke-static {p1}, Lcom/igrs/freelink/service/RuntimeInfoService;->access$100(Lcom/igrs/freelink/service/RuntimeInfoService;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 104
    iget-object p1, p0, Lcom/igrs/freelink/service/RuntimeInfoService$1;->this$0:Lcom/igrs/freelink/service/RuntimeInfoService;

    invoke-static {p1}, Lcom/igrs/freelink/service/RuntimeInfoService;->access$200(Lcom/igrs/freelink/service/RuntimeInfoService;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return v0
.end method
