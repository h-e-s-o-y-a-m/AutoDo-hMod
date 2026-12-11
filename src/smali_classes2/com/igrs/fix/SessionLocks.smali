.class public final Lcom/igrs/fix/SessionLocks;
.super Ljava/lang/Object;
.source "SessionLocks.java"


# static fields
.field private static highPerf:Landroid/net/wifi/WifiManager$WifiLock;

.field private static lowLatency:Landroid/net/wifi/WifiManager$WifiLock;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acquire(Landroid/net/wifi/WifiManager$WifiLock;)V
    .locals 1

    .line 48
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    .line 49
    :cond_0
    return-void
.end method

.method private static create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;
    .locals 0

    .line 42
    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    .line 43
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 44
    return-object p0
.end method

.method public static declared-synchronized onDevice(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 2

    const-class v0, Lcom/igrs/fix/SessionLocks;

    monitor-enter v0

    .line 19
    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    invoke-static {v1}, Lcom/igrs/fix/ServiceForeground;->setConnected(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 21
    if-eqz p1, :cond_3

    .line 22
    :try_start_1
    sget-object p1, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez p1, :cond_2

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "wifi"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 25
    :cond_1
    :try_start_2
    const-string p1, "hmod:perf"

    const/4 v1, 0x3

    invoke-static {p0, v1, p1}, Lcom/igrs/fix/SessionLocks;->create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p1

    sput-object p1, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    .line 26
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p1, v1, :cond_2

    .line 27
    const-string p1, "hmod:lowlat"

    const/4 v1, 0x4

    invoke-static {p0, v1, p1}, Lcom/igrs/fix/SessionLocks;->create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    sput-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    .line 30
    :cond_2
    sget-object p0, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->acquire(Landroid/net/wifi/WifiManager$WifiLock;)V

    .line 31
    sget-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->acquire(Landroid/net/wifi/WifiManager$WifiLock;)V

    goto :goto_1

    .line 33
    :cond_3
    sget-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->release(Landroid/net/wifi/WifiManager$WifiLock;)V

    .line 34
    sget-object p0, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->release(Landroid/net/wifi/WifiManager$WifiLock;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 38
    :goto_1
    goto :goto_2

    .line 36
    :catchall_0
    move-exception p0

    .line 39
    :goto_2
    monitor-exit v0

    return-void

    .line 18
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static release(Landroid/net/wifi/WifiManager$WifiLock;)V
    .locals 1

    .line 52
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 53
    :cond_0
    return-void
.end method
