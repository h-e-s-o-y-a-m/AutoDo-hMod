.class Lcom/igrs/freelink/MyApplication$1;
.super Ljava/lang/Object;
.source "MyApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V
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

    .line 111
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication$1;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 114
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/NettyClient;->onDestroy()V

    .line 115
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getIsHotConnect()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    invoke-static {}, Lcom/igrs/ap/ApManager;->getInstance()Lcom/igrs/ap/ApManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/ap/ApManager;->disconnect()V

    :cond_0
    return-void
.end method
