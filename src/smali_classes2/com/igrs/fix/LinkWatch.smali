.class public final Lcom/igrs/fix/LinkWatch;
.super Ljava/lang/Object;
.source "LinkWatch.java"


# static fields
.field private static final MAX_IDLE_IN_ROW:I = 0x3

.field private static ctxSeen:Ljava/lang/Object;

.field private static inRow:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized onIdle(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 5

    const-class v0, Lcom/igrs/fix/LinkWatch;

    monitor-enter v0

    .line 28
    :try_start_0
    instance-of v1, p1, Lio/netty/handler/timeout/IdleStateEvent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 29
    :cond_0
    :try_start_1
    check-cast p1, Lio/netty/handler/timeout/IdleStateEvent;

    .line 30
    invoke-virtual {p1}, Lio/netty/handler/timeout/IdleStateEvent;->state()Lio/netty/handler/timeout/IdleState;

    move-result-object v1

    sget-object v2, Lio/netty/handler/timeout/IdleState;->WRITER_IDLE:Lio/netty/handler/timeout/IdleState;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v1, v2, :cond_1

    monitor-exit v0

    return-void

    .line 31
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lio/netty/handler/timeout/IdleStateEvent;->isFirst()Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_4

    sget-object p1, Lcom/igrs/fix/LinkWatch;->ctxSeen:Ljava/lang/Object;

    if-eq p0, p1, :cond_2

    goto :goto_0

    .line 36
    :cond_2
    sget p1, Lcom/igrs/fix/LinkWatch;->inRow:I

    add-int/2addr p1, v1

    sput p1, Lcom/igrs/fix/LinkWatch;->inRow:I

    .line 37
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u043a\u0430\u043d\u0430\u043b \u043d\u0435 \u043f\u0440\u0438\u043d\u0438\u043c\u0430\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0435 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v1, Lcom/igrs/fix/LinkWatch;->inRow:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x4004000000000000L    # 2.5

    mul-double/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0441 \u2014 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u044e \u0438 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 39
    invoke-interface {p0}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object p0

    invoke-interface {p0}, Lio/netty/channel/Channel;->close()Lio/netty/channel/ChannelFuture;

    .line 42
    :cond_3
    goto :goto_1

    .line 32
    :cond_4
    :goto_0
    sput-object p0, Lcom/igrs/fix/LinkWatch;->ctxSeen:Ljava/lang/Object;

    .line 33
    sput v1, Lcom/igrs/fix/LinkWatch;->inRow:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 34
    monitor-exit v0

    return-void

    .line 41
    :catchall_0
    move-exception p0

    .line 43
    :goto_1
    monitor-exit v0

    return-void
.end method
