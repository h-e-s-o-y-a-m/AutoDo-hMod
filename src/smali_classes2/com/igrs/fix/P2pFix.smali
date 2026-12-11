.class public final Lcom/igrs/fix/P2pFix;
.super Ljava/lang/Object;
.source "P2pFix.java"


# static fields
.field private static final CONNECT_MAX_RETRIES:I = 0x3

.field private static final CONNECT_RETRY_DELAY_MS:J = 0x7d0L

.field private static final DISCOVER_MAX_DELAY_MS:J = 0x7530L

.field private static final DISCOVER_MAX_RESTARTS:I = 0x14

.field private static final DISCOVER_TOKEN:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final P2P_FAIL:I = 0x2763

.field private static final TAG:Ljava/lang/String; = "AutoDoFix"

.field private static connectRetries:I

.field private static discoverRestarts:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    .line 91
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/igrs/fix/P2pFix;->DISCOVER_TOKEN:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/igrs/fix/P2pFix;->getBoolean(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static getBoolean(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    .line 95
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 96
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 97
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 98
    :catchall_0
    move-exception p0

    .line 99
    const/4 p0, 0x0

    return p0
.end method

.method public static onConnectSuccess()V
    .locals 1

    .line 61
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 62
    sput v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 63
    return-void
.end method

.method public static onNewSession()V
    .locals 1

    .line 87
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 88
    sput v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 89
    return-void
.end method

.method public static rediscover(Lcom/igrs/p2p/P2pManager;)V
    .locals 7

    .line 67
    sget v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_0

    .line 68
    const-string p0, "AutoDoFix"

    const-string v0, "p2p discover: restart limit reached, stop scanning"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    return-void

    .line 71
    :cond_0
    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const-wide/16 v1, 0x3e8

    shl-long v0, v1, v0

    const-wide/16 v2, 0x7530

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 72
    sget v2, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 73
    sget-object v2, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/igrs/fix/P2pFix;->DISCOVER_TOKEN:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 74
    new-instance v4, Lcom/igrs/fix/P2pFix$2;

    invoke-direct {v4, p0}, Lcom/igrs/fix/P2pFix$2;-><init>(Lcom/igrs/p2p/P2pManager;)V

    .line 82
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    add-long/2addr v5, v0

    .line 74
    invoke-virtual {v2, v4, v3, v5, v6}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 83
    return-void
.end method

.method public static retryConnect(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V
    .locals 4

    .line 38
    sget v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    const-string v1, "AutoDoFix"

    const/4 v2, 0x3

    if-lt v0, v2, :cond_0

    .line 39
    const-string p1, "p2p connect: retries exhausted, reporting failure"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    const/4 p1, 0x0

    sput p1, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 41
    const-string v0, "retryConnect"

    invoke-static {p0, v0, p1}, Lcom/igrs/fix/P2pFix;->setBoolean(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 43
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance p1, Lcom/igrs/event/P2pEvent;

    const/16 v0, 0x2763

    const/4 v2, 0x0

    invoke-direct {p1, v0, v2}, Lcom/igrs/event/P2pEvent;-><init>(ILcom/igrs/p2p/P2pDevice;)V

    invoke-virtual {p0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    const-string p1, "post P2P_FAIL failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    :goto_0
    return-void

    .line 49
    :cond_0
    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "p2p connect: retry "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lcom/igrs/fix/P2pFix;->connectRetries:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    sget-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/fix/P2pFix$1;

    invoke-direct {v1, p0, p1}, Lcom/igrs/fix/P2pFix$1;-><init>(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V

    const-wide/16 p0, 0x7d0

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 57
    return-void
.end method

.method private static setBoolean(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 2

    .line 105
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 106
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 107
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    goto :goto_0

    .line 108
    :catchall_0
    move-exception p0

    .line 109
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "set "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " failed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AutoDoFix"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    :goto_0
    return-void
.end method
