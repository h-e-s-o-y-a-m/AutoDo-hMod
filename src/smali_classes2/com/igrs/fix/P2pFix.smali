.class public final Lcom/igrs/fix/P2pFix;
.super Ljava/lang/Object;
.source "P2pFix.java"


# static fields
.field private static final CONNECT_MAX_RETRIES:I = 0x3

.field private static final CONNECT_RETRY_DELAY_MS:J = 0x7d0L

.field private static final CONNECT_TOKEN:Ljava/lang/Object;

.field private static final DISCOVER_IDLE_DELAY_MS:J = 0xea60L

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

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    .line 101
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/igrs/fix/P2pFix;->CONNECT_TOKEN:Ljava/lang/Object;

    .line 102
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/igrs/fix/P2pFix;->DISCOVER_TOKEN:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .line 20
    sput p0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    return p0
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/igrs/fix/P2pFix;->getBoolean(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static getBoolean(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    .line 106
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 107
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 108
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 109
    :catchall_0
    move-exception p0

    .line 110
    const/4 p0, 0x0

    return p0
.end method

.method public static onConnectSuccess()V
    .locals 1

    .line 71
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 72
    sput v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 73
    return-void
.end method

.method public static onNewSession()V
    .locals 2

    .line 96
    sget-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/igrs/fix/P2pFix;->CONNECT_TOKEN:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 97
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 98
    sput v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 99
    return-void
.end method

.method public static rediscover(Lcom/igrs/p2p/P2pManager;)V
    .locals 7

    .line 79
    sget v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_0

    const-wide/32 v2, 0xea60

    goto :goto_0

    .line 80
    :cond_0
    const/4 v2, 0x5

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const-wide/16 v2, 0x3e8

    shl-long/2addr v2, v0

    const-wide/16 v4, 0x7530

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 81
    :goto_0
    sget v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    if-ge v0, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/igrs/fix/P2pFix;->discoverRestarts:I

    .line 82
    :cond_1
    sget-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/igrs/fix/P2pFix;->DISCOVER_TOKEN:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 83
    new-instance v4, Lcom/igrs/fix/P2pFix$2;

    invoke-direct {v4, p0}, Lcom/igrs/fix/P2pFix$2;-><init>(Lcom/igrs/p2p/P2pManager;)V

    .line 91
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    add-long/2addr v5, v2

    .line 83
    invoke-virtual {v0, v4, v1, v5, v6}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 92
    return-void
.end method

.method public static retryConnect(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V
    .locals 5

    .line 40
    sget v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    const-string v1, "AutoDoFix"

    const/4 v2, 0x3

    if-lt v0, v2, :cond_0

    .line 41
    const-string p1, "p2p connect: retries exhausted, reporting failure"

    invoke-static {v1, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const/4 p1, 0x0

    sput p1, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 43
    const-string v0, "retryConnect"

    invoke-static {p0, v0, p1}, Lcom/igrs/fix/P2pFix;->setBoolean(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 45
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

    .line 48
    goto :goto_0

    .line 46
    :catchall_0
    move-exception p0

    .line 47
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "post P2P_FAIL failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    :goto_0
    return-void

    .line 51
    :cond_0
    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/igrs/fix/P2pFix;->connectRetries:I

    .line 52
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

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    sget-object v0, Lcom/igrs/fix/P2pFix;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/igrs/fix/P2pFix;->CONNECT_TOKEN:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 54
    new-instance v2, Lcom/igrs/fix/P2pFix$1;

    invoke-direct {v2, p0, p1}, Lcom/igrs/fix/P2pFix$1;-><init>(Lcom/igrs/p2p/P2pManager;Ljava/lang/String;)V

    .line 66
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    const-wide/16 v3, 0x7d0

    add-long/2addr p0, v3

    .line 54
    invoke-virtual {v0, v2, v1, p0, p1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 67
    return-void
.end method

.method private static setBoolean(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 2

    .line 116
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 117
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 118
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    goto :goto_0

    .line 119
    :catchall_0
    move-exception p0

    .line 120
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "set "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AutoDoFix"

    invoke-static {p1, p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :goto_0
    return-void
.end method
