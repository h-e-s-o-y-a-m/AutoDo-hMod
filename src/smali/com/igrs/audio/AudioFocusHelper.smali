.class public Lcom/igrs/audio/AudioFocusHelper;
.super Ljava/lang/Object;
.source "AudioFocusHelper.java"


# instance fields
.field private afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private audioManager:Landroid/media/AudioManager;

.field private hasAudioFocus:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lcom/igrs/audio/AudioFocusHelper;->hasAudioFocus:Z

    const-string v0, "audio"

    .line 13
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/igrs/audio/AudioFocusHelper;->audioManager:Landroid/media/AudioManager;

    .line 14
    new-instance p1, Lcom/igrs/audio/AudioFocusHelper$1;

    invoke-direct {p1, p0}, Lcom/igrs/audio/AudioFocusHelper$1;-><init>(Lcom/igrs/audio/AudioFocusHelper;)V

    iput-object p1, p0, Lcom/igrs/audio/AudioFocusHelper;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/audio/AudioFocusHelper;)Z
    .locals 0

    .line 7
    iget-boolean p0, p0, Lcom/igrs/audio/AudioFocusHelper;->hasAudioFocus:Z

    return p0
.end method

.method static synthetic access$002(Lcom/igrs/audio/AudioFocusHelper;Z)Z
    .locals 0

    .line 7
    iput-boolean p1, p0, Lcom/igrs/audio/AudioFocusHelper;->hasAudioFocus:Z

    return p1
.end method


# virtual methods
.method public abandonAudioFocus()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/igrs/audio/AudioFocusHelper;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/igrs/audio/AudioFocusHelper;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/igrs/audio/AudioFocusHelper;->hasAudioFocus:Z

    return-void
.end method

.method public requestAudioFocus()Z
    .locals 4

    .line 38
    iget-object v0, p0, Lcom/igrs/audio/AudioFocusHelper;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/igrs/audio/AudioFocusHelper;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 41
    iput-boolean v3, p0, Lcom/igrs/audio/AudioFocusHelper;->hasAudioFocus:Z

    return v3

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
