.class public Lcom/igrs/common/CountTimer;
.super Landroid/os/CountDownTimer;
.source "CountTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/common/CountTimer$ICountTimerCallback;,
        Lcom/igrs/common/CountTimer$ITickCallback;
    }
.end annotation


# instance fields
.field private callback:Lcom/igrs/common/CountTimer$ICountTimerCallback;

.field private currentMillisUntilFinished:J

.field private isFinish:Z

.field public newMillisInFuture:J

.field private tickCallback:Lcom/igrs/common/CountTimer$ITickCallback;


# direct methods
.method public constructor <init>(JJLcom/igrs/common/CountTimer$ICountTimerCallback;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 p3, 0x0

    .line 11
    iput-boolean p3, p0, Lcom/igrs/common/CountTimer;->isFinish:Z

    .line 17
    iput-object p5, p0, Lcom/igrs/common/CountTimer;->callback:Lcom/igrs/common/CountTimer$ICountTimerCallback;

    .line 18
    iput-wide p1, p0, Lcom/igrs/common/CountTimer;->newMillisInFuture:J

    return-void
.end method

.method public constructor <init>(JJLcom/igrs/common/CountTimer$ITickCallback;Lcom/igrs/common/CountTimer$ICountTimerCallback;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 p3, 0x0

    .line 11
    iput-boolean p3, p0, Lcom/igrs/common/CountTimer;->isFinish:Z

    .line 23
    iput-object p6, p0, Lcom/igrs/common/CountTimer;->callback:Lcom/igrs/common/CountTimer$ICountTimerCallback;

    .line 24
    iput-object p5, p0, Lcom/igrs/common/CountTimer;->tickCallback:Lcom/igrs/common/CountTimer$ITickCallback;

    .line 25
    iput-wide p1, p0, Lcom/igrs/common/CountTimer;->newMillisInFuture:J

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/igrs/common/CountTimer;->isFinish:Z

    .line 38
    iget-object v0, p0, Lcom/igrs/common/CountTimer;->callback:Lcom/igrs/common/CountTimer$ICountTimerCallback;

    if-eqz v0, :cond_0

    .line 39
    invoke-interface {v0}, Lcom/igrs/common/CountTimer$ICountTimerCallback;->onFinish()V

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 1

    .line 45
    iput-wide p1, p0, Lcom/igrs/common/CountTimer;->currentMillisUntilFinished:J

    .line 46
    iget-object v0, p0, Lcom/igrs/common/CountTimer;->tickCallback:Lcom/igrs/common/CountTimer$ITickCallback;

    if-eqz v0, :cond_0

    .line 47
    invoke-interface {v0, p1, p2}, Lcom/igrs/common/CountTimer$ITickCallback;->onTick(J)V

    :cond_0
    return-void
.end method

.method public updateDuration(J)V
    .locals 0

    .line 29
    iput-wide p1, p0, Lcom/igrs/common/CountTimer;->newMillisInFuture:J

    .line 30
    invoke-virtual {p0}, Lcom/igrs/common/CountTimer;->cancel()V

    return-void
.end method
