.class public final Lcom/igrs/fix/VideoGate;
.super Ljava/lang/Object;
.source "VideoGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/VideoGate$WritableCheck;
    }
.end annotation


# static fields
.field private static final KEY_REQUEST_INTERVAL_MS:J = 0x1f4L

.field private static final MAIN:Landroid/os/Handler;

.field private static final NEXT_IS_KEY:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "AutoDoFix"

.field private static final WRITABLE_POLL_MS:J = 0x64L

.field private static volatile dropped:J

.field private static volatile lastKeyRequest:J

.field private static volatile waitingForKey:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/igrs/fix/VideoGate;->MAIN:Landroid/os/Handler;

    .line 32
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 25
    sget-boolean v0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    return v0
.end method

.method static synthetic access$100()V
    .locals 0

    .line 25
    invoke-static {}, Lcom/igrs/fix/VideoGate;->requestKeyThrottled()V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 25
    sget-object v0, Lcom/igrs/fix/VideoGate;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static allow(Lio/netty/channel/Channel;)Z
    .locals 9

    .line 54
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 55
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 56
    const/4 v1, 0x1

    if-nez p0, :cond_0

    .line 57
    return v1

    .line 60
    :cond_0
    :try_start_0
    invoke-interface {p0}, Lio/netty/channel/Channel;->isWritable()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x1

    const-string v5, "AutoDoFix"

    const/4 v6, 0x0

    if-nez v2, :cond_2

    .line 61
    :try_start_1
    sget-boolean v0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    if-nez v0, :cond_1

    .line 62
    const-string v0, "video: channel congested, dropping frames until next key frame"

    invoke-static {v5, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    sput-boolean v1, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 64
    sget-object v0, Lcom/igrs/fix/VideoGate;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/igrs/fix/VideoGate$WritableCheck;

    invoke-direct {v2, p0}, Lcom/igrs/fix/VideoGate$WritableCheck;-><init>(Lio/netty/channel/Channel;)V

    const-wide/16 v7, 0x64

    invoke-virtual {v0, v2, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    :cond_1
    sget-wide v7, Lcom/igrs/fix/VideoGate;->dropped:J

    add-long/2addr v7, v3

    sput-wide v7, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 67
    return v6

    .line 69
    :cond_2
    sget-boolean p0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    if-eqz p0, :cond_4

    .line 70
    if-eqz v0, :cond_3

    .line 71
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "video: resumed on key frame, dropped="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/igrs/fix/VideoGate;->dropped:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    sput-boolean v6, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 73
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 74
    return v1

    .line 76
    :cond_3
    invoke-static {}, Lcom/igrs/fix/VideoGate;->requestKeyThrottled()V

    .line 77
    sget-wide v7, Lcom/igrs/fix/VideoGate;->dropped:J

    add-long/2addr v7, v3

    sput-wide v7, Lcom/igrs/fix/VideoGate;->dropped:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    return v6

    .line 82
    :cond_4
    nop

    .line 83
    return v1

    .line 80
    :catchall_0
    move-exception p0

    .line 81
    return v1
.end method

.method public static markKeyFrame()V
    .locals 2

    .line 49
    sget-object v0, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 50
    return-void
.end method

.method private static requestKeyThrottled()V
    .locals 6

    .line 103
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 104
    sget-wide v2, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 105
    return-void

    .line 107
    :cond_0
    sput-wide v0, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    .line 109
    :try_start_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    .line 110
    if-eqz v0, :cond_1

    .line 111
    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->requestKey()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    :cond_1
    goto :goto_0

    .line 113
    :catchall_0
    move-exception v0

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestKey failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/igrs/fix/LogFile;->shortTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AutoDoFix"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    :goto_0
    return-void
.end method

.method public static reset()V
    .locals 2

    .line 42
    const/4 v0, 0x0

    sput-boolean v0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 43
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 44
    sput-wide v0, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    .line 45
    return-void
.end method
