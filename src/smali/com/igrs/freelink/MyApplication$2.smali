.class Lcom/igrs/freelink/MyApplication$2;
.super Ljava/lang/Object;
.source "MyApplication.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/MyApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/MyApplication;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/MyApplication;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication$2;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    const-string p1, "PlayerView->\u6709\u5bc6\u7801->showPassword-\u300bonCallState->State:"

    const-string v0, "handler->"

    const/4 v1, 0x0

    .line 273
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$2;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$100(Lcom/igrs/freelink/MyApplication;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$2;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$200(Lcom/igrs/freelink/MyApplication;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 277
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$2;->this$0:Lcom/igrs/freelink/MyApplication;

    const-string v2, "phone"

    invoke-virtual {v0, v2}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 279
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallState()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1
.end method
