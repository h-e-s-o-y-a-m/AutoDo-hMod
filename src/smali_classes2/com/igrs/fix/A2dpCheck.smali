.class public final Lcom/igrs/fix/A2dpCheck;
.super Ljava/lang/Object;
.source "A2dpCheck.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static stillConnected(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 4

    .line 36
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 37
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 38
    :cond_0
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 41
    :cond_1
    :try_start_0
    const-class v0, Landroid/bluetooth/BluetoothDevice;

    const-string v2, "isConnected"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 42
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 44
    :cond_2
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p0

    .line 45
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 37
    :cond_3
    :goto_1
    return v1
.end method

.method public static validate()V
    .locals 3

    .line 22
    :try_start_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    .line 23
    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    iget-object v1, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 25
    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getCurrent_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 26
    :cond_1
    invoke-static {v1}, Lcom/igrs/fix/A2dpCheck;->stillConnected(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 27
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    .line 28
    const-string v0, "A2DP: \u043c\u0430\u0448\u0438\u043d\u0430 \u0443\u0436\u0435 \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u043f\u043e Bluetooth-\u0437\u0432\u0443\u043a\u0443, \u0441\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u044e"

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    :cond_2
    goto :goto_1

    .line 25
    :cond_3
    :goto_0
    return-void

    .line 30
    :catchall_0
    move-exception v0

    .line 32
    :goto_1
    return-void
.end method
