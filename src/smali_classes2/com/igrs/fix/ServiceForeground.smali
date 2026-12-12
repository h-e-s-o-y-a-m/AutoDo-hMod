.class public final Lcom/igrs/fix/ServiceForeground;
.super Ljava/lang/Object;
.source "ServiceForeground.java"


# static fields
.field static final ACTION_DISCONNECT:Ljava/lang/String; = "com.igrs.auto.fix.HMOD_DISCONNECT"

.field private static final CHANNEL:Ljava/lang/String; = "hmod_service"

.field private static final ID:I = 0x1c86

.field private static final MAIN:Landroid/os/Handler;

.field private static final STATS:Ljava/lang/Runnable;

.field private static final STATS_MS:J = 0x1388L

.field private static volatile connected:Z

.field private static receiver:Landroid/content/BroadcastReceiver;

.field private static volatile service:Landroid/app/Service;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/igrs/fix/ServiceForeground;->MAIN:Landroid/os/Handler;

    .line 37
    new-instance v0, Lcom/igrs/fix/ServiceForeground$1;

    invoke-direct {v0}, Lcom/igrs/fix/ServiceForeground$1;-><init>()V

    sput-object v0, Lcom/igrs/fix/ServiceForeground;->STATS:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 27
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    return v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 27
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static build(Landroid/content/Context;Z)Landroid/app/Notification;
    .locals 9

    .line 159
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 160
    if-eqz v0, :cond_0

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 161
    :cond_0
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    const/16 v3, 0x1c86

    invoke-static {p0, v3, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 163
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ic_stat_hmod"

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 164
    if-nez v3, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 165
    :cond_2
    if-eqz p1, :cond_3

    const-string v4, "car_connected"

    goto :goto_1

    :cond_3
    const-string v4, "car_waiting"

    :goto_1
    invoke-static {v4}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 166
    new-instance v5, Landroid/app/Notification$Builder;

    const-string v6, "hmod_service"

    invoke-direct {v5, p0, v6}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 167
    invoke-virtual {v5, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 168
    const-string v5, "AutoDo hMod"

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 169
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 170
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 171
    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 172
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 173
    const-string v6, "service"

    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 174
    if-eqz p1, :cond_4

    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 175
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->stats()Ljava/lang/String;

    move-result-object v6

    .line 176
    const-string v7, "debug"

    invoke-static {v7}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 177
    new-instance v7, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v7}, Landroid/app/Notification$BigTextStyle;-><init>()V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "\n"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 178
    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 180
    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 181
    :cond_5
    if-eqz p1, :cond_6

    .line 182
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.igrs.auto.fix.HMOD_DISCONNECT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 183
    const/16 v0, 0x1c87

    invoke-static {p0, v0, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 185
    new-instance p1, Landroid/app/Notification$Action$Builder;

    move-object v0, v1

    check-cast v0, Landroid/graphics/drawable/Icon;

    const-string v0, "disconnect"

    invoke-static {v0}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0, p0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 187
    :cond_6
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x1f

    if-lt p0, p1, :cond_7

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 188
    :cond_7
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method static disconnect()V
    .locals 2

    .line 112
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/fix/ServiceForeground$2;

    invoke-direct {v1}, Lcom/igrs/fix/ServiceForeground$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 131
    return-void
.end method

.method public static isConnected()Z
    .locals 1

    .line 47
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    return v0
.end method

.method public static onDebugChanged()V
    .locals 3

    .line 95
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/igrs/fix/ServiceForeground;->STATS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 96
    sget-boolean v2, Lcom/igrs/fix/ServiceForeground;->connected:Z

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 97
    :cond_0
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->refresh()V

    .line 98
    :goto_0
    return-void
.end method

.method static refresh()V
    .locals 3

    .line 101
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 102
    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    :try_start_0
    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 105
    if-eqz v1, :cond_1

    sget-boolean v2, Lcom/igrs/fix/ServiceForeground;->connected:Z

    invoke-static {v0, v2}, Lcom/igrs/fix/ServiceForeground;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v2, 0x1c86

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    :cond_1
    goto :goto_0

    .line 106
    :catchall_0
    move-exception v0

    .line 108
    :goto_0
    return-void
.end method

.method private static registerReceiver(Landroid/app/Service;)V
    .locals 4

    .line 134
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    return-void

    .line 135
    :cond_0
    new-instance v0, Lcom/igrs/fix/ServiceForeground$3;

    invoke-direct {v0}, Lcom/igrs/fix/ServiceForeground$3;-><init>()V

    sput-object v0, Lcom/igrs/fix/ServiceForeground;->receiver:Landroid/content/BroadcastReceiver;

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    sget-object v1, Lcom/igrs/fix/ServiceForeground;->receiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.igrs.auto.fix.HMOD_DISCONNECT"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v0, v3}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 143
    return-void
.end method

.method public static setConnected(Z)V
    .locals 4

    .line 80
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    if-ne v0, p0, :cond_0

    return-void

    .line 81
    :cond_0
    sput-boolean p0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    .line 82
    if-eqz p0, :cond_1

    invoke-static {}, Lcom/igrs/fix/TouchProbe;->reset()V

    invoke-static {}, Lcom/igrs/fix/VideoGate;->reset()V

    .line 83
    :cond_1
    if-eqz p0, :cond_2

    const-string v0, "\u043c\u0430\u0448\u0438\u043d\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    const-string v0, "\u043c\u0430\u0448\u0438\u043d\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    :goto_0
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 84
    if-eqz p0, :cond_3

    const-string v0, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435"

    goto :goto_1

    :cond_3
    const-string v0, "\u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435"

    :goto_1
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->snapshot(Ljava/lang/String;)V

    .line 85
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->refresh()V

    .line 86
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/igrs/fix/ServiceForeground;->STATS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 87
    if-eqz p0, :cond_4

    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 88
    :cond_4
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 89
    if-eqz v0, :cond_5

    invoke-static {v0}, Lcom/igrs/fix/HmodTile;->requestUpdate(Landroid/content/Context;)V

    .line 90
    :cond_5
    if-eqz p0, :cond_6

    if-eqz v0, :cond_6

    invoke-static {v0}, Lcom/igrs/fix/HidSdp;->onConnected(Landroid/content/Context;)V

    .line 91
    :cond_6
    return-void
.end method

.method public static start(Landroid/app/Service;)V
    .locals 5

    .line 53
    const-string v0, "hmod_service"

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 54
    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-nez v2, :cond_0

    .line 55
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "ch_name"

    invoke-static {v3}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 56
    const-string v0, "ch_desc"

    invoke-static {v0}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 57
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 58
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 60
    :cond_0
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    invoke-static {p0, v0}, Lcom/igrs/fix/ServiceForeground;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x1c86

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    .line 61
    sput-object p0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 62
    invoke-static {p0}, Lcom/igrs/fix/ServiceForeground;->registerReceiver(Landroid/app/Service;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    goto :goto_0

    .line 63
    :catchall_0
    move-exception p0

    .line 65
    :goto_0
    return-void
.end method

.method static stats()Ljava/lang/String;
    .locals 4

    .line 152
    sget v0, Lcom/igrs/util/RuntimeInfo;->info_bit:I

    int-to-float v0, v0

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v0, v1

    const v1, 0x47c35000    # 100000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stats_fps"

    invoke-static {v2}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/igrs/util/RuntimeInfo;->info_send_fps:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    div-int/lit8 v3, v0, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rem-int/lit8 v0, v0, 0xa

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 154
    const-string v1, "mbit"

    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 Wi-Fi "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lcom/igrs/util/RuntimeInfo;->info_speed:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 155
    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    return-object v0
.end method

.method public static stop(Landroid/app/Service;)V
    .locals 1

    .line 70
    :try_start_0
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 71
    :cond_0
    invoke-static {p0}, Lcom/igrs/fix/ServiceForeground;->unregisterReceiver(Landroid/app/Service;)V

    .line 72
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    goto :goto_0

    .line 74
    :catchall_0
    move-exception p0

    .line 76
    :goto_0
    return-void
.end method

.method private static unregisterReceiver(Landroid/app/Service;)V
    .locals 1

    .line 146
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->receiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 148
    :goto_0
    const/4 p0, 0x0

    sput-object p0, Lcom/igrs/fix/ServiceForeground;->receiver:Landroid/content/BroadcastReceiver;

    .line 149
    return-void
.end method
