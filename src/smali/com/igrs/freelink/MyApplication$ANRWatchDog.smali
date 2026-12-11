.class public Lcom/igrs/freelink/MyApplication$ANRWatchDog;
.super Ljava/lang/Thread;
.source "MyApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/MyApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ANRWatchDog"
.end annotation


# static fields
.field public static final ACTIVITY_ANR_TIMEOUT:I = 0xfa0

.field public static final MESSAGE_WATCHDOG_TIME_TICK:I

.field private static timeTick:I

.field private static final watchDogHandler:Landroid/os/Handler;


# instance fields
.field private lastTimeTick:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 159
    new-instance v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog$1;

    invoke-direct {v0}, Lcom/igrs/freelink/MyApplication$ANRWatchDog$1;-><init>()V

    sput-object v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->watchDogHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, -0x1

    .line 156
    iput v0, p0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->lastTimeTick:I

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 148
    sget v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->timeTick:I

    return v0
.end method

.method static synthetic access$002(I)I
    .locals 0

    .line 148
    sput p0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->timeTick:I

    return p0
.end method

.method static synthetic access$008()I
    .locals 2

    .line 148
    sget v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->timeTick:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->timeTick:I

    return v0
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 170
    :goto_0
    sget-object v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->watchDogHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const-wide/16 v0, 0xfa0

    .line 172
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 174
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 177
    :goto_1
    sget v0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->timeTick:I

    iget v1, p0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->lastTimeTick:I

    if-eq v0, v1, :cond_0

    .line 180
    iput v0, p0, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->lastTimeTick:I

    goto :goto_0

    .line 178
    :cond_0
    new-instance v0, Lcom/igrs/util/ANRException;

    invoke-direct {v0}, Lcom/igrs/util/ANRException;-><init>()V

    throw v0
.end method
