.class public final Lcom/igrs/fix/SessionQuiet;
.super Ljava/lang/Object;
.source "SessionQuiet.java"


# static fields
.field private static volatile scanPausedLogged:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blockBleScan()Z
    .locals 2

    .line 22
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->isConnected()Z

    move-result v0

    .line 23
    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/igrs/fix/SessionQuiet;->scanPausedLogged:Z

    if-nez v1, :cond_0

    .line 24
    const/4 v1, 0x1

    sput-boolean v1, Lcom/igrs/fix/SessionQuiet;->scanPausedLogged:Z

    .line 25
    const-string v1, "\u043f\u043e\u0438\u0441\u043a \u043c\u0430\u0448\u0438\u043d \u043f\u043e BLE \u0438 Wi-Fi Direct \u043d\u0430 \u043f\u0430\u0443\u0437\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430 \u0441\u0435\u0441\u0441\u0438\u0438"

    invoke-static {v1}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    goto :goto_0

    .line 26
    :cond_0
    if-nez v0, :cond_1

    .line 27
    const/4 v1, 0x0

    sput-boolean v1, Lcom/igrs/fix/SessionQuiet;->scanPausedLogged:Z

    .line 29
    :cond_1
    :goto_0
    return v0
.end method

.method public static blockP2pServices()Z
    .locals 1

    .line 34
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->isConnected()Z

    move-result v0

    return v0
.end method

.method public static keepOnMainDestroy()Z
    .locals 1

    .line 39
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 40
    :cond_0
    const-string v0, "\u0433\u043b\u0430\u0432\u043d\u043e\u0435 \u043e\u043a\u043d\u043e \u0437\u0430\u043a\u0440\u044b\u0442\u043e, \u0441\u0435\u0441\u0441\u0438\u044f \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f \u0432 \u0444\u043e\u043d\u0435"

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 41
    const/4 v0, 0x1

    return v0
.end method
