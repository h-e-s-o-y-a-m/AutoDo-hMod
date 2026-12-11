.class Lcom/igrs/audio/AudioHelper$2;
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
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/igrs/audio/AudioHelper$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 82
    :goto_0
    iget-object v0, p0, Lcom/igrs/audio/AudioHelper$2;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result v0

    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$100()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 83
    iget-object v0, p0, Lcom/igrs/audio/AudioHelper$2;->val$context:Landroid/content/Context;

    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$100()I

    move-result v1

    invoke-static {v0, v1}, Lcom/igrs/audio/AudioHelper;->setAudioVolume(Landroid/content/Context;I)V

    const-wide/16 v0, 0x1e

    .line 85
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    iget-object v0, p0, Lcom/igrs/audio/AudioHelper$2;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/igrs/audio/AudioHelper;->getAudioVolume(Landroid/content/Context;)I

    move-result v0

    .line 90
    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u9759\u97f3\u6062\u590d\u8bbe\u7f6e\u7684 setAudioMute volumeMute111="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",olderVolume:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/igrs/audio/AudioHelper;->access$100()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 87
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    return-void
.end method
