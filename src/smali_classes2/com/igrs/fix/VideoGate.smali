.class public final Lcom/igrs/fix/VideoGate;
.super Ljava/lang/Object;
.source "VideoGate.java"


# static fields
.field private static final KEY_REQUEST_INTERVAL_MS:J = 0x1f4L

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

.field private static volatile dropped:J

.field private static volatile lastKeyRequest:J

.field private static volatile waitingForKey:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method public static allow(Lio/netty/channel/Channel;)Z
    .locals 8

    .line 48
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 49
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 50
    const/4 v1, 0x1

    if-nez p0, :cond_0

    .line 51
    return v1

    .line 54
    :cond_0
    :try_start_0
    invoke-interface {p0}, Lio/netty/channel/Channel;->isWritable()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x1

    const-string v4, "AutoDoFix"

    const/4 v5, 0x0

    if-nez p0, :cond_2

    .line 55
    :try_start_1
    sget-boolean p0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    if-nez p0, :cond_1

    .line 56
    const-string p0, "video: channel congested, dropping frames until next key frame"

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :cond_1
    sput-boolean v1, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 59
    sget-wide v6, Lcom/igrs/fix/VideoGate;->dropped:J

    add-long/2addr v6, v2

    sput-wide v6, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 60
    return v5

    .line 62
    :cond_2
    sget-boolean p0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    if-eqz p0, :cond_4

    .line 63
    if-eqz v0, :cond_3

    .line 64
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

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    sput-boolean v5, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 66
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 67
    return v1

    .line 69
    :cond_3
    invoke-static {}, Lcom/igrs/fix/VideoGate;->requestKeyThrottled()V

    .line 70
    sget-wide v6, Lcom/igrs/fix/VideoGate;->dropped:J

    add-long/2addr v6, v2

    sput-wide v6, Lcom/igrs/fix/VideoGate;->dropped:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    return v5

    .line 75
    :cond_4
    nop

    .line 76
    return v1

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    return v1
.end method

.method public static markKeyFrame()V
    .locals 2

    .line 43
    sget-object v0, Lcom/igrs/fix/VideoGate;->NEXT_IS_KEY:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 44
    return-void
.end method

.method private static requestKeyThrottled()V
    .locals 6

    .line 80
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 81
    sget-wide v2, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 82
    return-void

    .line 84
    :cond_0
    sput-wide v0, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    .line 86
    :try_start_0
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    .line 87
    if-eqz v0, :cond_1

    .line 88
    invoke-virtual {v0}, Lcom/igrs/medialib/ScreenRecordManager;->requestKey()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    :cond_1
    goto :goto_0

    .line 90
    :catchall_0
    move-exception v0

    .line 91
    const-string v1, "AutoDoFix"

    const-string v2, "requestKey failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 93
    :goto_0
    return-void
.end method

.method public static reset()V
    .locals 2

    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lcom/igrs/fix/VideoGate;->waitingForKey:Z

    .line 37
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/igrs/fix/VideoGate;->dropped:J

    .line 38
    sput-wide v0, Lcom/igrs/fix/VideoGate;->lastKeyRequest:J

    .line 39
    return-void
.end method
