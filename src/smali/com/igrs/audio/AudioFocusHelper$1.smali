.class Lcom/igrs/audio/AudioFocusHelper$1;
.super Ljava/lang/Object;
.source "AudioFocusHelper.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/audio/AudioFocusHelper;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/audio/AudioFocusHelper;


# direct methods
.method constructor <init>(Lcom/igrs/audio/AudioFocusHelper;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/igrs/audio/AudioFocusHelper$1;->this$0:Lcom/igrs/audio/AudioFocusHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 1

    const/4 v0, -0x2

    if-eq p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 25
    iget-object p1, p0, Lcom/igrs/audio/AudioFocusHelper$1;->this$0:Lcom/igrs/audio/AudioFocusHelper;

    invoke-static {p1}, Lcom/igrs/audio/AudioFocusHelper;->access$000(Lcom/igrs/audio/AudioFocusHelper;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 27
    iget-object p1, p0, Lcom/igrs/audio/AudioFocusHelper$1;->this$0:Lcom/igrs/audio/AudioFocusHelper;

    invoke-static {p1, v0}, Lcom/igrs/audio/AudioFocusHelper;->access$002(Lcom/igrs/audio/AudioFocusHelper;Z)Z

    goto :goto_1

    .line 19
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/igrs/audio/AudioFocusHelper$1;->this$0:Lcom/igrs/audio/AudioFocusHelper;

    invoke-static {p1}, Lcom/igrs/audio/AudioFocusHelper;->access$000(Lcom/igrs/audio/AudioFocusHelper;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 21
    iget-object p1, p0, Lcom/igrs/audio/AudioFocusHelper$1;->this$0:Lcom/igrs/audio/AudioFocusHelper;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/audio/AudioFocusHelper;->access$002(Lcom/igrs/audio/AudioFocusHelper;Z)Z

    :cond_2
    :goto_1
    return-void
.end method
