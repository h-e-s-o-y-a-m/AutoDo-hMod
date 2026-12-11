.class Lcom/igrs/audio/AudioHelper$1;
.super Ljava/lang/Object;
.source "AudioHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/audio/AudioHelper;->setAudioMute(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$audioManager:Landroid/media/AudioManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/media/AudioManager;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/igrs/audio/AudioHelper$1;->val$audioManager:Landroid/media/AudioManager;

    iput-object p2, p0, Lcom/igrs/audio/AudioHelper$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 49
    const-class v0, Landroid/media/AudioManager;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "getStreamMinVolume"

    invoke-static {v0, v2, v1}, Lcom/igrs/audio/AudioHelper;->isMethodExist(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    .line 51
    iget-object v2, p0, Lcom/igrs/audio/AudioHelper$1;->val$audioManager:Landroid/media/AudioManager;

    invoke-virtual {v2, v1}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v3

    .line 53
    :cond_0
    iget-object v2, p0, Lcom/igrs/audio/AudioHelper$1;->val$context:Landroid/content/Context;

    invoke-static {v2}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result v2

    :cond_1
    :goto_0
    if-lez v2, :cond_2

    .line 56
    :try_start_0
    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u9759\u97f3\u8bbe\u7f6e setAudioVolume volume="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v2, p0, Lcom/igrs/audio/AudioHelper$1;->val$context:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/igrs/audio/AudioHelper;->setAudioVolume(Landroid/content/Context;I)V

    const-wide/16 v4, 0x1e

    .line 58
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 60
    iget-object v2, p0, Lcom/igrs/audio/AudioHelper$1;->val$context:Landroid/content/Context;

    invoke-static {v2}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result v2

    .line 61
    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u9759\u97f3\u8bbe\u7f6e\u4e0d\u6210\u540e setAudioVolume volume="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 63
    iget-object v3, p0, Lcom/igrs/audio/AudioHelper$1;->val$audioManager:Landroid/media/AudioManager;

    invoke-virtual {v3, v1}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 66
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_2
    return-void
.end method
