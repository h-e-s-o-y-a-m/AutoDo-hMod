.class public Lcom/igrs/freelink/util/TTS_player;
.super Ljava/lang/Object;
.source "TTS_player.java"


# static fields
.field public static final KEY_SOUND_A1:I = 0x1

.field private static final TONE_LENGTH_MS:I = 0x1e

.field private static final TONE_RELATIVE_VOLUME:I = 0x50

.field private static volatile instance:Lcom/igrs/freelink/util/TTS_player;


# instance fields
.field private context:Landroid/content/Context;

.field private mSoundPool:Landroid/media/SoundPool;

.field private mToneGenerator:Landroid/media/ToneGenerator;

.field private mToneGeneratorLock:Ljava/lang/Object;

.field private soundPoolMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 6

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->mToneGeneratorLock:Ljava/lang/Object;

    .line 57
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->context:Landroid/content/Context;

    .line 66
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x3

    .line 67
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    .line 69
    new-instance v1, Landroid/media/SoundPool$Builder;

    invoke-direct {v1}, Landroid/media/SoundPool$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    .line 72
    new-instance v1, Lcom/igrs/freelink/util/TTS_player$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/util/TTS_player$1;-><init>(Lcom/igrs/freelink/util/TTS_player;)V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->soundPoolMap:Ljava/util/HashMap;

    const/4 v1, 0x1

    .line 79
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    iget-object v4, p0, Lcom/igrs/freelink/util/TTS_player;->context:Landroid/content/Context;

    const v5, 0x7f0e0001

    invoke-virtual {v3, v4, v5, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static getInstance()Lcom/igrs/freelink/util/TTS_player;
    .locals 2

    .line 46
    sget-object v0, Lcom/igrs/freelink/util/TTS_player;->instance:Lcom/igrs/freelink/util/TTS_player;

    if-nez v0, :cond_1

    .line 47
    const-class v0, Lcom/igrs/freelink/util/TTS_player;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-object v1, Lcom/igrs/freelink/util/TTS_player;->instance:Lcom/igrs/freelink/util/TTS_player;

    if-nez v1, :cond_0

    .line 49
    new-instance v1, Lcom/igrs/freelink/util/TTS_player;

    invoke-direct {v1}, Lcom/igrs/freelink/util/TTS_player;-><init>()V

    sput-object v1, Lcom/igrs/freelink/util/TTS_player;->instance:Lcom/igrs/freelink/util/TTS_player;

    .line 51
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 53
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/freelink/util/TTS_player;->instance:Lcom/igrs/freelink/util/TTS_player;

    return-object v0
.end method


# virtual methods
.method public play(I)V
    .locals 14

    if-nez p1, :cond_0

    .line 102
    iget-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    iget-object p1, p0, Lcom/igrs/freelink/util/TTS_player;->soundPoolMap:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x64

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    goto :goto_0

    .line 104
    :cond_0
    iget-object v7, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    iget-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->soundPoolMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v11, 0x64

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual/range {v7 .. v13}, Landroid/media/SoundPool;->play(IFFIIF)I

    :goto_0
    return-void
.end method

.method public stop(I)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0, p1}, Landroid/media/SoundPool;->stop(I)V

    .line 111
    iget-object p1, p0, Lcom/igrs/freelink/util/TTS_player;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {p1}, Landroid/media/SoundPool;->release()V

    :cond_0
    return-void
.end method
