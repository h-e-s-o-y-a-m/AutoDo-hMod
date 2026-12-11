.class Lcom/igrs/audio/AudioManage$1;
.super Ljava/lang/Object;
.source "AudioManage.java"

# interfaces
.implements Lcom/igrs/audio/OnPcmCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/audio/AudioManage;->startPlay(Landroid/media/AudioManager;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/audio/AudioManage;


# direct methods
.method constructor <init>(Lcom/igrs/audio/AudioManage;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/igrs/audio/AudioManage$1;->this$0:Lcom/igrs/audio/AudioManage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPcm([B)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/igrs/audio/AudioManage$1;->this$0:Lcom/igrs/audio/AudioManage;

    invoke-static {v0}, Lcom/igrs/audio/AudioManage;->access$000(Lcom/igrs/audio/AudioManage;)Lcom/igrs/audio/OnPcmCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/igrs/audio/AudioManage$1;->this$0:Lcom/igrs/audio/AudioManage;

    invoke-static {v0}, Lcom/igrs/audio/AudioManage;->access$000(Lcom/igrs/audio/AudioManage;)Lcom/igrs/audio/OnPcmCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/igrs/audio/OnPcmCallback;->onPcm([B)V

    :cond_0
    return-void
.end method
