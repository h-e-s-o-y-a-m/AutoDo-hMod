.class public final Lcom/igrs/fix/ServiceForeground;
.super Ljava/lang/Object;
.source "ServiceForeground.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "hmod_service"

.field private static final ID:I = 0x1c86

.field private static volatile connected:Z

.field private static volatile service:Landroid/app/Service;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static build(Landroid/content/Context;Z)Landroid/app/Notification;
    .locals 5

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 69
    if-eqz v0, :cond_0

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 70
    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x1c86

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 72
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ic_stat_hmod"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 73
    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 74
    :cond_2
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "hmod_service"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 76
    const-string v1, "AutoDo hMod"

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 77
    if-eqz p1, :cond_3

    const-string p1, "\u041c\u0430\u0448\u0438\u043d\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    goto :goto_1

    :cond_3
    const-string p1, "\u0416\u0434\u0451\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043c\u0430\u0448\u0438\u043d\u044b"

    :goto_1
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 78
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 79
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 80
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 81
    const-string v1, "service"

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 82
    if-eqz v0, :cond_4

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 83
    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_5

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 84
    :cond_5
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public static setConnected(Z)V
    .locals 2

    .line 53
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    if-ne v0, p0, :cond_0

    return-void

    .line 54
    :cond_0
    sput-boolean p0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    .line 55
    if-eqz p0, :cond_1

    invoke-static {}, Lcom/igrs/fix/TouchProbe;->reset()V

    .line 56
    :cond_1
    if-eqz p0, :cond_2

    const-string v0, "\u043c\u0430\u0448\u0438\u043d\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    const-string v0, "\u043c\u0430\u0448\u0438\u043d\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    :goto_0
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 57
    if-eqz p0, :cond_3

    const-string v0, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435"

    goto :goto_1

    :cond_3
    const-string v0, "\u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435"

    :goto_1
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->snapshot(Ljava/lang/String;)V

    .line 58
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 59
    if-nez v0, :cond_4

    return-void

    .line 61
    :cond_4
    :try_start_0
    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 62
    if-eqz v1, :cond_5

    invoke-static {v0, p0}, Lcom/igrs/fix/ServiceForeground;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object p0

    const/16 v0, 0x1c86

    invoke-virtual {v1, v0, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    :cond_5
    goto :goto_2

    .line 63
    :catchall_0
    move-exception p0

    .line 65
    :goto_2
    return-void
.end method

.method public static start(Landroid/app/Service;)V
    .locals 5

    .line 28
    const-string v0, "hmod_service"

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 29
    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-nez v2, :cond_0

    .line 30
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043c\u0430\u0448\u0438\u043d\u043e\u0439"

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 31
    const-string v0, "AutoDo hMod \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u0436\u0434\u0451\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043c\u0430\u0448\u0438\u043d\u044b"

    invoke-virtual {v2, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 32
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 33
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 35
    :cond_0
    sget-boolean v0, Lcom/igrs/fix/ServiceForeground;->connected:Z

    invoke-static {p0, v0}, Lcom/igrs/fix/ServiceForeground;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x1c86

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    .line 36
    sput-object p0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    goto :goto_0

    .line 37
    :catchall_0
    move-exception p0

    .line 39
    :goto_0
    return-void
.end method

.method public static stop(Landroid/app/Service;)V
    .locals 1

    .line 44
    :try_start_0
    sget-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/igrs/fix/ServiceForeground;->service:Landroid/app/Service;

    .line 45
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    goto :goto_0

    .line 47
    :catchall_0
    move-exception p0

    .line 49
    :goto_0
    return-void
.end method
