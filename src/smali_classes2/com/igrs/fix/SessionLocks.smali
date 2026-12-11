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

    .line 47
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    .line 48
    :cond_0
    return-void
.end method

.method private static create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    .line 42
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 43
    return-object p0
.end method

.method public static declared-synchronized onDevice(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 2

    const-class v0, Lcom/igrs/fix/SessionLocks;

    monitor-enter v0

    .line 20
    if-eqz p1, :cond_2

    .line 21
    :try_start_0
    sget-object p1, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez p1, :cond_1

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "wifi"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 24
    :cond_0
    :try_start_1
    const-string p1, "hmod:perf"

    const/4 v1, 0x3

    invoke-static {p0, v1, p1}, Lcom/igrs/fix/SessionLocks;->create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p1

    sput-object p1, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    .line 25
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p1, v1, :cond_1

    .line 26
    const-string p1, "hmod:lowlat"

    const/4 v1, 0x4

    invoke-static {p0, v1, p1}, Lcom/igrs/fix/SessionLocks;->create(Landroid/net/wifi/WifiManager;ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    sput-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    .line 29
    :cond_1
    sget-object p0, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->acquire(Landroid/net/wifi/WifiManager$WifiLock;)V

    .line 30
    sget-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->acquire(Landroid/net/wifi/WifiManager$WifiLock;)V

    goto :goto_0

    .line 32
    :cond_2
    sget-object p0, Lcom/igrs/fix/SessionLocks;->lowLatency:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->release(Landroid/net/wifi/WifiManager$WifiLock;)V

    .line 33
    sget-object p0, Lcom/igrs/fix/SessionLocks;->highPerf:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-static {p0}, Lcom/igrs/fix/SessionLocks;->release(Landroid/net/wifi/WifiManager$WifiLock;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    :goto_0
    goto :goto_1

    .line 35
    :catchall_0
    move-exception p0

    .line 38
    :goto_1
    monitor-exit v0

    return-void
.end method

.method private static release(Landroid/net/wifi/WifiManager$WifiLock;)V
    .locals 1

    .line 51
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 52
    :cond_0
    return-void
.end method
