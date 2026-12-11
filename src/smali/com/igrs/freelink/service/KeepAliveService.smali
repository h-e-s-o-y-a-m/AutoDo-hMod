.class public Lcom/igrs/freelink/service/KeepAliveService;
.super Landroid/app/Service;
.source "KeepAliveService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/service/KeepAliveService$MyHandler;
    }
.end annotation


# static fields
.field public static final CHANNEL_ONE_ID:Ljava/lang/String; = "nyd001"

.field public static final CHANNEL_ONE_NAME:Ljava/lang/String; = "\u8bfa\u79d2\u8d37"

.field public static thread:Ljava/lang/Thread;


# instance fields
.field handler:Lcom/igrs/freelink/service/KeepAliveService$MyHandler;

.field private isRun:Z

.field private mContext:Landroid/content/Context;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field notification:Landroid/app/Notification;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/igrs/freelink/service/KeepAliveService;->isRun:Z

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/service/KeepAliveService;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/igrs/freelink/service/KeepAliveService;->isRun:Z

    return p0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .line 140
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Not yet implemented"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onDestroy()V
    .locals 3

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Lcom/igrs/freelink/service/KeepAliveService;->isRun:Z

    const/4 v1, 0x1

    .line 146
    invoke-virtual {p0, v1}, Lcom/igrs/freelink/service/KeepAliveService;->stopForeground(Z)V

    .line 147
    sget-object v1, Lcom/igrs/freelink/service/KeepAliveService;->thread:Ljava/lang/Thread;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 148
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 149
    sput-object v2, Lcom/igrs/freelink/service/KeepAliveService;->thread:Ljava/lang/Thread;

    .line 151
    :cond_0
    iget-object v1, p0, Lcom/igrs/freelink/service/KeepAliveService;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1

    .line 152
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 154
    :cond_1
    iget-object v1, p0, Lcom/igrs/freelink/service/KeepAliveService;->handler:Lcom/igrs/freelink/service/KeepAliveService$MyHandler;

    if-eqz v1, :cond_2

    .line 155
    invoke-virtual {v1, v0}, Lcom/igrs/freelink/service/KeepAliveService$MyHandler;->removeMessages(I)V

    .line 156
    iput-object v2, p0, Lcom/igrs/freelink/service/KeepAliveService;->handler:Lcom/igrs/freelink/service/KeepAliveService$MyHandler;

    .line 158
    :cond_2
    invoke-virtual {p0}, Lcom/igrs/freelink/service/KeepAliveService;->stopSelf()V

    .line 159
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 64
    iput-object p0, p0, Lcom/igrs/freelink/service/KeepAliveService;->mContext:Landroid/content/Context;

    .line 65
    invoke-virtual {p0}, Lcom/igrs/freelink/service/KeepAliveService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "power"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const p2, 0x3000001a

    const-string p3, "SimpleTimer"

    .line 66
    invoke-virtual {p1, p2, p3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 67
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/igrs/freelink/MainActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 68
    iget-object p2, p0, Lcom/igrs/freelink/service/KeepAliveService;->mContext:Landroid/content/Context;

    const/high16 p3, 0x4000000

    const/4 v0, 0x0

    invoke-static {p2, v0, p1, p3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 73
    new-instance p2, Landroid/app/Notification$Builder;

    iget-object p3, p0, Lcom/igrs/freelink/service/KeepAliveService;->mContext:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const p3, 0x7f0700c4

    .line 74
    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 75
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object p2

    const-string p3, "music"

    .line 76
    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    const p3, 0x7f0f001d

    .line 77
    invoke-virtual {p0, p3}, Lcom/igrs/freelink/service/KeepAliveService;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 p3, 0x1

    .line 78
    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 v1, 0x2

    .line 79
    invoke-virtual {p2, v1}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 80
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 81
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 85
    new-instance p2, Landroid/app/NotificationChannel;

    const-string v1, "\u8bfa\u79d2\u8d37"

    const-string v2, "nyd001"

    invoke-direct {p2, v2, v1, p3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 86
    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->enableLights(Z)V

    .line 87
    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v0, -0x1

    .line 88
    invoke-virtual {p2, v0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    const-string v0, "notification"

    .line 89
    invoke-virtual {p0, v0}, Lcom/igrs/freelink/service/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 90
    invoke-virtual {v0, p2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 91
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 94
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->notification:Landroid/app/Notification;

    const/16 p2, 0x64

    .line 97
    invoke-virtual {p0, p2, p1}, Lcom/igrs/freelink/service/KeepAliveService;->startForeground(ILandroid/app/Notification;)V

    .line 100
    sget-object p1, Lcom/igrs/freelink/service/KeepAliveService;->thread:Ljava/lang/Thread;

    if-nez p1, :cond_0

    .line 101
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/igrs/freelink/service/KeepAliveService$1;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/service/KeepAliveService$1;-><init>(Lcom/igrs/freelink/service/KeepAliveService;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object p1, Lcom/igrs/freelink/service/KeepAliveService;->thread:Ljava/lang/Thread;

    .line 124
    :try_start_0
    new-instance p1, Lcom/igrs/freelink/service/KeepAliveService$MyHandler;

    invoke-direct {p1, p0}, Lcom/igrs/freelink/service/KeepAliveService$MyHandler;-><init>(Lcom/igrs/freelink/service/KeepAliveService;)V

    iput-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->handler:Lcom/igrs/freelink/service/KeepAliveService$MyHandler;

    .line 125
    sget-object p1, Lcom/igrs/freelink/service/KeepAliveService;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 127
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 130
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez p1, :cond_1

    const p1, 0x7f0e0002

    .line 131
    invoke-static {p0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 132
    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 133
    iget-object p1, p0, Lcom/igrs/freelink/service/KeepAliveService;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    :cond_1
    return p3
.end method
