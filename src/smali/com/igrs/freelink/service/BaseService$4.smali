.class Lcom/igrs/freelink/service/BaseService$4;
.super Ljava/lang/Object;
.source "BaseService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/BaseService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/BaseService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/BaseService;)V
    .locals 0

    .line 811
    iput-object p1, p0, Lcom/igrs/freelink/service/BaseService$4;->this$0:Lcom/igrs/freelink/service/BaseService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 814
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 815
    invoke-static {}, Lcom/igrs/freelink/util/TTS_player;->getInstance()Lcom/igrs/freelink/util/TTS_player;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/igrs/freelink/util/TTS_player;->play(I)V

    :cond_0
    return v1
.end method
