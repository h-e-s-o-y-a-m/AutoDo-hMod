.class public Lcom/igrs/audio/AudioManage;
.super Ljava/lang/Object;
.source "AudioManage.java"


# static fields
.field private static instance:Lcom/igrs/audio/AudioManage;


# instance fields
.field private isExit:Z

.field private onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

.field private playerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/igrs/audio/OpusPlayer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/igrs/audio/AudioManage;->isExit:Z

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/audio/AudioManage;)Lcom/igrs/audio/OnPcmCallback;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/igrs/audio/AudioManage;->onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

    return-object p0
.end method

.method public static getInstance()Lcom/igrs/audio/AudioManage;
    .locals 2

    .line 31
    sget-object v0, Lcom/igrs/audio/AudioManage;->instance:Lcom/igrs/audio/AudioManage;

    if-nez v0, :cond_1

    .line 32
    const-class v0, Lcom/igrs/audio/AudioManage;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/igrs/audio/AudioManage;->instance:Lcom/igrs/audio/AudioManage;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lcom/igrs/audio/AudioManage;

    invoke-direct {v1}, Lcom/igrs/audio/AudioManage;-><init>()V

    sput-object v1, Lcom/igrs/audio/AudioManage;->instance:Lcom/igrs/audio/AudioManage;

    .line 36
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 38
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/audio/AudioManage;->instance:Lcom/igrs/audio/AudioManage;

    return-object v0
.end method


# virtual methods
.method public clean(Ljava/lang/String;)V
    .locals 1

    .line 24
    :try_start_0
    iget-object v0, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/audio/OpusPlayer;

    .line 25
    invoke-virtual {p1}, Lcom/igrs/audio/OpusPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/igrs/audio/AudioManage;->isExit:Z

    .line 68
    const-class v0, Lcom/igrs/audio/AudioManage;

    monitor-enter v0

    const/4 v1, 0x0

    .line 69
    :try_start_0
    sput-object v1, Lcom/igrs/audio/AudioManage;->instance:Lcom/igrs/audio/AudioManage;

    .line 70
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public rev_msg(Ljava/lang/String;B[B)V
    .locals 2

    .line 75
    iget-object p2, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/igrs/audio/OpusPlayer;

    if-eqz p2, :cond_0

    .line 77
    invoke-virtual {p2, p3}, Lcom/igrs/audio/OpusPlayer;->putData([B)V

    goto :goto_0

    .line 79
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    const-wide/32 v0, 0xc350

    rem-long/2addr p2, v0

    const-wide/16 v0, 0x0

    cmp-long p2, p2, v0

    if-nez p2, :cond_1

    .line 80
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "rev audio dev_id->"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " player is null"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnPcmCallback(Lcom/igrs/audio/OnPcmCallback;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/igrs/audio/AudioManage;->onPcmCallback:Lcom/igrs/audio/OnPcmCallback;

    return-void
.end method

.method public startPlay(Landroid/media/AudioManager;Ljava/lang/String;)V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/audio/OpusPlayer;

    if-nez v0, :cond_0

    .line 44
    new-instance v0, Lcom/igrs/audio/OpusPlayer;

    new-instance v1, Lcom/igrs/audio/AudioManage$1;

    invoke-direct {v1, p0}, Lcom/igrs/audio/AudioManage$1;-><init>(Lcom/igrs/audio/AudioManage;)V

    invoke-direct {v0, p1, v1}, Lcom/igrs/audio/OpusPlayer;-><init>(Landroid/media/AudioManager;Lcom/igrs/audio/OnPcmCallback;)V

    .line 52
    iget-object p1, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-virtual {v0}, Lcom/igrs/audio/OpusPlayer;->start()V

    :cond_0
    return-void
.end method

.method public startPlay32(Landroid/media/AudioManager;Ljava/lang/String;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/audio/OpusPlayer;

    if-nez v0, :cond_0

    .line 60
    new-instance v0, Lcom/igrs/audio/OpusPlayer;

    invoke-direct {v0, p1}, Lcom/igrs/audio/OpusPlayer;-><init>(Landroid/media/AudioManager;)V

    .line 61
    iget-object p1, p0, Lcom/igrs/audio/AudioManage;->playerMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    invoke-virtual {v0}, Lcom/igrs/audio/OpusPlayer;->start32()V

    :cond_0
    return-void
.end method
